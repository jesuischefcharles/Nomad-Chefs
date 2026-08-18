import { chatGPTSignOutPath, requireChatGPTUser } from "../chatgpt-auth";
import ChefPanel from "./panel";
export const dynamic="force-dynamic";
export default async function ChefDashboard(){const user=await requireChatGPTUser("/chef-dashboard");return <><div className="portalTop"><a className="brand" href="/"><b>N</b>NOMAD <i>CHEF</i></a><div>{user.displayName} · <a href={chatGPTSignOutPath("/")}>Sign out</a></div></div><ChefPanel/></>}
