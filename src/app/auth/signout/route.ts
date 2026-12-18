import { NextResponse, type NextRequest } from 'next/server';
import { createClient } from '@/lib/supabase/server';

/**
 * Sign out and return to the sign-in page.
 *
 * The redirect stays on the origin the request came in on: a fixed
 * `localhost:3000` sent anyone on another host or port (127.0.0.1, a deployed
 * address) to a different origin, where their cookies do not apply.
 */
export async function POST(request: NextRequest) {
  const supabase = await createClient();
  // Close the open entry of the login audit while the session still exists.
  await supabase.rpc('auth_logout_record').then(
    () => undefined,
    () => undefined,
  );
  await supabase.auth.signOut();
  const base = process.env.NEXT_PUBLIC_SITE_URL || request.nextUrl.origin;
  return NextResponse.redirect(new URL('/login', base), { status: 303 });
}
