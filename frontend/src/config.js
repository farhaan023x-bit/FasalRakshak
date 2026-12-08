const rawApiBase = import.meta.env.VITE_API_BASE_URL;

export const API_BASE_URL =
  rawApiBase !== undefined
    ? rawApiBase.replace(/\/+$/, '')
    : typeof window !== 'undefined' && window.location.port === '5173'
      ? 'http://127.0.0.1:8000'
      : '';

export function resolveAudioSrc(data) {
  if (data?.audio_data_url) return data.audio_data_url;
  if (data?.audio_url) return `${API_BASE_URL}${data.audio_url}`;
  return null;
}
