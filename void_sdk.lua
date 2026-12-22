-- Load this file as a server_script in the calling resource before your script.
VoidSDK={}
function VoidSDK.log(name,version)
 local bridge=exports['void_bridge_sixm']
 if not bridge:RegisterIntegration({name=name,version=version,events={'community.log'}}) then return nil,'registration denied' end
 return function(summary)
  if type(summary)~='string' or #summary>120 or not summary:find('%S') or summary:find('[%c@]') then return false end
  return bridge:SendEvent('community.log',{summary=summary})
 end
end
function VoidSDK.summary(event,text)
 return exports['void-bridge']:TriggerVoidEvent(event,text)
end
