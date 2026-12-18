import type { SupabaseClient } from '@supabase/supabase-js';

/** id -> label for each table asked for. */
export type LabelMaps = Record<string, Map<number, string>>;

/**
 * The display names of referenced rows, read through `admin_lookup_options`.
 *
 * That function is SECURITY INVOKER, so a caller only gets the names of rows
 * their own policies let them read. A table they cannot read - or a failed
 * call - simply yields an empty map, and `label()` falls back to the number.
 */
export async function loadLabels(supabase: SupabaseClient, tables: string[]): Promise<LabelMaps> {
  const entries = await Promise.all(
    tables.map(async (table) => {
      const { data, error } = await supabase.rpc('admin_lookup_options', { p_table: table });
      const map = new Map<number, string>();
      if (!error && Array.isArray(data)) {
        for (const row of data as { id: number; label: string | null }[]) {
          if (row.label) map.set(Number(row.id), row.label);
        }
      }
      return [table, map] as const;
    }),
  );
  return Object.fromEntries(entries);
}

/** The name of a referenced row, or its number when the name is not visible. */
export function label(maps: LabelMaps, table: string, id: number | null | undefined): string {
  if (id === null || id === undefined) return '—';
  return maps[table]?.get(Number(id)) ?? `#${id}`;
}
