import { onRequest } from './functions/api/journal.js';
export default {async fetch(request,env){const path=new URL(request.url).pathname;if(path==='/api/journal'||path==='/api/state')return onRequest({request,env});if(path.startsWith('/api/'))return new Response(JSON.stringify({error:'Not found'}),{status:404,headers:{'Content-Type':'application/json'}});return env.ASSETS.fetch(request);}};
