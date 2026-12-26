export const REPO = 'mancini-ma-tech/ARIA-OS';
const BASE = 'https://api.github.com/repos/' + REPO;
const endpoints = {
 repo: '', runs: '/actions/runs?per_page=50', pulls: '/pulls?state=all&per_page=50',
 releases: '/releases?per_page=30', issues: '/issues?state=open&per_page=50',
 branches: '/branches?per_page=100', docs: '/git/trees/main?recursive=1', commits: '/commits?per_page=20'
};
export async function fetchSource(source, fetcher = fetch) {
 if (!Object.hasOwn(endpoints,source)) throw new Error('Fonte sconosciuta.');
 const response = await fetcher(BASE + endpoints[source], {
  headers:{Accept:'application/vnd.github+json'}, signal:AbortSignal.timeout(18000), cache:'no-store'
 });
 if (!response.ok) {
  const reset = response.headers.get('x-ratelimit-reset');
  const retryAt = reset ? new Date(Number(reset)*1000).toISOString() : null;
  throw Object.assign(new Error(response.status===404?'Fonte non disponibile pubblicamente su GitHub.':response.status===403||response.status===429?'Limite API GitHub raggiunto. Riprova dopo il ripristino.':'GitHub non ha completato la richiesta.'),{retryAt});
 }
 const data = await response.json();
 return {data,fetchedAt:new Date().toISOString(),limited:source==='docs'?Boolean(data.truncated):source==='repo'?false:!!response.headers.get('link')?.includes('rel="next"')};
}
