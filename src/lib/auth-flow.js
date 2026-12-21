// Flujos de acceso compartidos entre no-open-yola.org (.org) y la casa de Sayri (.com).
// El login vive en .org; si el destino es .com se entrega la sesión por el fragmento
// de la URL (nunca viaja al servidor) y la página de destino la canjea con setSession.
const COM_HOSTS = new Set(['www.yolabysayri.com', 'yolabysayri.com'])
const LOCAL_NEXT = /^\/(?!\/)[^\s\\]*$/

export function resolveNext(raw) {
  if (!raw) return null
  const value = String(raw).trim()
  if (LOCAL_NEXT.test(value)) return { type: 'local', url: value }
  try {
    const u = new URL(value)
    if (u.protocol === 'https:' && COM_HOSTS.has(u.hostname)) {
      return { type: 'com', url: 'https://www.yolabysayri.com' + u.pathname + u.search }
    }
  } catch { /* URL inválida */ }
  return null
}

export function handoffUrl(targetUrl, session) {
  const fragment = new URLSearchParams({
    access_token: session.access_token,
    refresh_token: session.refresh_token,
    token_type: session.token_type || 'bearer',
    expires_in: String(session.expires_in ?? 3600),
    type: 'handoff',
  })
  return targetUrl + '#' + fragment.toString()
}

export function redirectWithSession(session, next) {
  if (!session || !next) return false
  if (next.type === 'local') {
    window.location.replace(next.url)
    return true
  }
  if (next.type === 'com') {
    window.location.replace(handoffUrl(next.url, session))
    return true
  }
  return false
}
