// Descargas oficiales de YOLA — fuente única para la web.
//
// Los binarios viven en GitHub Releases (NO-OPEN-YOLA/yola-releases):
// - Windows: alias de nombre fijo (YOLA-windows-setup.exe / YOLA-windows.msi)
//   en el último release estable (latest).
// - Linux y Android: releases rolling (prerelease) con nombres fijos.

export const RELEASES_PAGE =
  'https://github.com/NO-OPEN-YOLA/yola-releases/releases';

export const WINDOWS_SETUP =
  'https://github.com/NO-OPEN-YOLA/yola-releases/releases/latest/download/YOLA-windows-setup.exe';
export const WINDOWS_MSI =
  'https://github.com/NO-OPEN-YOLA/yola-releases/releases/latest/download/YOLA-windows.msi';
export const LINUX_APPIMAGE =
  'https://github.com/NO-OPEN-YOLA/yola-releases/releases/download/linux/YOLA-linux.AppImage';
export const LINUX_DEB =
  'https://github.com/NO-OPEN-YOLA/yola-releases/releases/download/linux/YOLA-linux.deb';
export const ANDROID_APK =
  'https://github.com/NO-OPEN-YOLA/yola-releases/releases/download/android/YOLA-android.apk';

// Funciona con la carpeta en español (Descargas) o en inglés (Downloads).
export const LINUX_COMMAND =
  'cd ~/Descargas 2>/dev/null || cd ~/Downloads; chmod +x YOLA-linux.AppImage && ./YOLA-linux.AppImage';

export type OsId = 'windows' | 'linux' | 'android' | 'macos' | 'ios' | 'unknown';
export type SupportedOs = 'windows' | 'linux' | 'android';

export function osFromUa(userAgent: string, platform = '', maxTouchPoints = 0): OsId {
  const ua = userAgent.toLowerCase();
  const plat = platform.toLowerCase();

  // Android primero: su user-agent contiene "Linux".
  if (ua.includes('android')) return 'android';
  if (/iphone|ipad|ipod/.test(ua)) return 'ios';
  // iPadOS 13+ se presenta como Macintosh con pantalla táctil.
  if (plat === 'macintel' && maxTouchPoints > 1) return 'ios';
  if (ua.includes('windows') || plat.includes('win')) return 'windows';
  if (ua.includes('mac os') || ua.includes('macintosh') || plat.includes('mac')) return 'macos';
  if (ua.includes('linux') || ua.includes('x11') || plat.includes('linux')) return 'linux';
  return 'unknown';
}

export function detectOS(): OsId {
  if (typeof navigator === 'undefined') return 'unknown';
  const uaData = (navigator as Navigator & { userAgentData?: { platform?: string } }).userAgentData;
  return osFromUa(
    navigator.userAgent || '',
    uaData?.platform || navigator.platform || '',
    navigator.maxTouchPoints || 0,
  );
}

export function detectArch(): 'x64' | 'arm64' | 'unknown' {
  if (typeof navigator === 'undefined') return 'unknown';
  const ua = (navigator.userAgent || '').toLowerCase();
  if (/aarch64|arm64|armv8/.test(ua)) return 'arm64';
  if (/x86_64|amd64|win64|x64|wow64|intel mac/.test(ua)) return 'x64';
  return 'unknown';
}

export function isSupportedOs(os: OsId): os is SupportedOs {
  return os === 'windows' || os === 'linux' || os === 'android';
}

export function recommendedDownload(os: SupportedOs): { label: string; href: string } {
  switch (os) {
    case 'windows':
      return { label: 'Descargar para Windows', href: WINDOWS_SETUP };
    case 'linux':
      return { label: 'Descargar para Linux', href: LINUX_APPIMAGE };
    case 'android':
      return { label: 'Descargar para Android', href: ANDROID_APK };
  }
}
