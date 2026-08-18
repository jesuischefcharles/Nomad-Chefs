/**
 * Returns the verified identity injected by the active hosting gateway.
 *
 * ChatGPT Sites uses `oai-authenticated-user-email`. An independent
 * Cloudflare deployment should protect authenticated routes with Cloudflare
 * Access, which injects `cf-access-authenticated-user-email` after login.
 */
export function authenticatedEmail(request: Request): string {
  return (
    request.headers.get("cf-access-authenticated-user-email") ||
    request.headers.get("oai-authenticated-user-email") ||
    ""
  )
    .trim()
    .toLowerCase();
}
