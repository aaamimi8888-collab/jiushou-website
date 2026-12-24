export async function onRequestPost(context){
  const {request,env}=context;
  try{
    const key=env.SERVERCHAN_SENDKEY;
    if(!key)return Response.json({ok:false,error:'SERVERCHAN_SENDKEY not configured'},{status:200});
    const d=await request.json();
    const name=String(d.name||'').slice(0,50),contact=String(d.contact||'').slice(0,100),
          message=String(d.message||'').slice(0,1000);
    const time=new Date().toLocaleString('zh-CN',{timeZone:'Asia/Shanghai'});
    const body=new URLSearchParams({
      title:'就手官网：新客户留言提醒',
      desp:`**客户姓名：** ${name}\n\n**联系方式：** ${contact}\n\n**留言内容：** ${message}\n\n**提交时间：** ${time}\n\n请登录后台「客户咨询管理」查看处理。`});
    const r=await fetch(`https://sctapi.ftqq.com/${key}.send`,{method:'POST',
      headers:{'Content-Type':'application/x-www-form-urlencoded'},body});
    const t=await r.text();
    console.log('ServerChan result',r.status,t.slice(0,200));
    return Response.json({ok:r.ok});
  }catch(e){console.error('notify error',e);return Response.json({ok:false,error:String(e)},{status:200})}
}
