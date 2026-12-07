// Web has no lesson reminders (see push.native.ts).
export async function registerPush() {}
export async function unregisterPush() {}
export function useNotificationLinks() {}
export function onPushReceived(_callback: () => void) {
  return () => {};
}
export async function dismissPushes(_isAbout: (url: string) => boolean) {}
