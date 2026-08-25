--[[ since there are no enums in lua we will use variables ]]
BEFORE = "BEFORE"
AFTER = "AFTER"

-- Register all Toolbar actions and initialize all UI changes

function initUi()
  app.registerUi({ ["menu"] = "Add note pages before", ["callback"] = "addPagesBefore" });
  app.registerUi({ ["menu"] = "Add note pages after", ["callback"] = "addPagesAfter" });
end

--[[ function
1. Create a copy of the current pdf file that is opened.
2. Open the file in Xournall++
3. Create empty note files before or after.
]]

function copyAndOpenCurrentDocument()
  local filePath = app.getDocumentStructure()["xoppFilename"]

  local position = filePath:reverse():find("/")
  local dirPathString = string.sub(filePath, 0, string.len(filePath) - position + 1)
  local fileNameWithExtension = string.sub(filePath, string.len(filePath) - position + 2, string.len(filePath))

  --[[ Create the saved file a new, and add "_copy" to its name]]
  local newFileName = fileNameCounter(fileNameWithExtension)

  if newFileName ~= nil then
    --[[ Copy the file ]]
    local f = assert(io.open(filePath, "rb"))
    local content = f:read("*all")
    local newFile = io.open(dirPathString .. newFileName, "w")
    newFile:write(content)
    newFile:close()
    f:close()
    if app.openFile(dirPathString .. newFileName, 0, true) == "success" then
      app.openDialog("Document copied", { "Ok" }, "")
    end
  else
    showErrorDialog("FileNaming Error")
  end
end

function fileNameCounter(fileNameWithExtension)
  --[[ If filename is already 'FILENAME_copy' -> get the copy name and add an '1' after it. If there is already a number containerd after the filename increment the number]]
  local fileNameWoExtension = fileNameWithExtension:gsub(".xopp", "")
  local newFileName
  local positionOfWordCopy = string.find(fileNameWoExtension, "_copy")
  if positionOfWordCopy == nil then
    -- "_copy" is not in the fileName so the name gets appended with "_copy" first
    newFileName = fileNameWoExtension .. "_copy" .. ".xopp";
    return newFileName
  elseif positionOfWordCopy ~= 0 then
    --"_copy" is in the filename already
    local fileCopyCount = string.sub(fileNameWoExtension, positionOfWordCopy + string.len("_copy"),
      string.len(fileNameWoExtension))
    local fileCountNumber = tonumber(fileCopyCount)
    if fileCountNumber == nil then
      -- -> This is the first copy; the filename already contains "_copy" and there hasn't been a copy number added
      newFileName = fileNameWoExtension .. "1" .. ".xopp";
      return newFileName
    elseif type(fileCountNumber) == "number" then
      -- there already is a copy count number, increment it and add it to the fileName

      local fileCopyCount = math.floor(fileCopyCount + 1)

      local fileNameWoNumber = string.sub(fileNameWoExtension, 0, positionOfWordCopy + string.len("_copy") -1)

      newFileName = fileNameWoNumber .. fileCopyCount .. ".xopp";
      
      return newFileName
    end
  else
    showErrorDialog("FileNaming Error")
  end
end

function showErrorDialog(msg)
  app.openDialog(msg, { "Ok" }, "", true)
end

function addBlankePage(position)
  if position == BEFORE then
    app.activateAction("new-page-before")
  elseif position == AFTER then
    app.activateAction("new-page-after")
  else
    --[[ ! no such position]]
  end
  app.changeCurrentPageBackground("plain")
end

function createABlankCoverPage()
  --[[ Since the first .xopp fiels page will never be shown in pairs but rather as a standalone. We'll create a blank page before ]]
  app.scrollToPage(1)
  addBlankePage(BEFORE)
end

--[[ The file needs to be saved first so that it has a name and a directory it lies in. With this a copy of the file can be created  ]]
function isFileSavedAsXompp()
  local fileName = app.getDocumentStructure()["xoppFilename"] --[[ xoppFilename ]]
  if fileName == nil or fileName == "" then
    return false
  else
    return true
  end
end

function addPagesBefore()
  if isFileSavedAsXompp() then
    copyAndOpenCurrentDocument()
    local table = app.getDocumentStructure()["pages"] --[[ xoppFilename ]]

    createABlankCoverPage()
    app.scrollToPage(1, true)

    local tableLength = #table
    for i = 1, tableLength, 1 do
      addBlankePage(BEFORE)
      app.scrollToPage(2, true)
    end
  else
    showErrorDialog("Error, file needs to be saved first")
  end
end

function addPagesAfter()
  if isFileSavedAsXompp() then
    copyAndOpenCurrentDocument()
    local table = app.getDocumentStructure()["pages"] --[[ xoppFilename ]]
    local tableLength = #table

    createABlankCoverPage()
    app.scrollToPage(1, true)

    for i = 1, tableLength, 1 do
      addBlankePage(AFTER)
      app.scrollToPage(1, true)
    end
  else
    showErrorDialog("Error, file needs to be saved first")
  end
end