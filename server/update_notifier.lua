

function sendWithFile(webhookUrl, embedData, filePath, fileName)
    if not filePath or not fileName then
        local payload = {
            embeds = { embedData }
        }
        
        PerformHttpRequest(webhookUrl, function(statusCode, responseBody, headers)
            if Config.Debug then
                if statusCode == 204 or statusCode == 200 then
                    print("^2[TStudio Update Validator]^7 Validation summary processed successfully")
                else
                    print("^1[TStudio Update Validator]^7 Failed to process validation summary. Code: " .. tostring(statusCode))
                end
            end
        end, "POST", json.encode(payload), {
            ["Content-Type"] = "application/json"
        })
        return
    end
    
    local file = io.open(filePath, "r")
    if not file then
        if Config.Debug then
            print("^1[TStudio Update Validator]^7 Unable to access validation document: " .. filePath)
        end
        return
    end
    
    local fileContent = file:read("*all")
    file:close()
    
    local boundary = "----TStudioValidationBoundary" .. tostring(math.random(1000000, 9999999))
    
    local formData = {}
    
    table.insert(formData, "--" .. boundary)
    table.insert(formData, "Content-Disposition: form-data; name=\"payload_json\"")
    table.insert(formData, "Content-Type: application/json")
    table.insert(formData, "")
    table.insert(formData, json.encode({
        embeds = { embedData }
    }))
    
    table.insert(formData, "--" .. boundary)
    table.insert(formData, "Content-Disposition: form-data; name=\"file\"; filename=\"" .. fileName .. "\"")
    table.insert(formData, "Content-Type: text/plain")
    table.insert(formData, "")
    table.insert(formData, fileContent)
    table.insert(formData, "--" .. boundary .. "--")
    
    local requestBody = table.concat(formData, "\r\n")
    
    PerformHttpRequest(webhookUrl, function(statusCode, responseBody, headers)
        if Config.Debug then
            if statusCode == 204 or statusCode == 200 then
                print("^2[TStudio Update Validator]^7 Validation report with documentation processed successfully")
            else
                print("^1[TStudio Update Validator]^7 Failed to process validation report with documentation. Code: " .. tostring(statusCode))
                if responseBody then
                    print("^1[Debug Response]^7 " .. tostring(responseBody))
                end
            end
        end
        
        if filePath then
            os.remove(filePath)
        end
    end, "POST", requestBody, {
        ["Content-Type"] = "multipart/form-data; boundary=" .. boundary
    })
end

local DiscordWebhook = {}
DiscordWebhook.sendWithFile = sendWithFile

return DiscordWebhook


