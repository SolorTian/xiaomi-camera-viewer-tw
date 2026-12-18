#include "EnableAssertions.h"
#include "ui/Locale.h"
#include <cassert>
#include <string_view>
#include <cstdio>
int main() {
 using namespace xv::i18n;
 chinese=false;
 assert(std::string_view(tr("File"))=="File");
 assert(std::string_view(tr("Traditional Chinese"))=="Traditional Chinese");
 chinese=true;
 assert(std::string_view(tr("File"))=="檔案");
 assert(std::string_view(tr("Language"))=="語言");
 assert(std::string_view(tr("Taiwan"))=="台灣");
 assert(std::string_view(tr("Camera zoom"))=="攝影機變焦");
 assert(std::string_view(tr("not in the map"))=="not in the map");
 char b[256]; std::snprintf(b,sizeof b,tr("%zu clips, %s to %s"),size_t(5),"A","B");
 assert(std::string_view(b)=="5 段影片，A 至 B");
 chinese=false;
 assert(std::string_view(tr("Camera zoom"))=="Camera zoom");
 assert(std::string_view(tr("Save clip"))=="Save clip");
}
