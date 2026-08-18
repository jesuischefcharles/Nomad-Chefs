import { chatGPTSignOutPath, requireChatGPTUser } from "../chatgpt-auth";
import AdminPanel from "./panel";
export const dynamic="force-dynamic";
export default async function AdminPage(){const user=await requireChatGPTUser("/admin");return <><div className="portalTop"><a className="brand" href="/"><b>N</b>NOMAD <i>ADMIN</i></a><div>{user.displayName} · <a href={chatGPTSignOutPath("/")}>Sign out</a></div></div><AdminPanel/></>}
