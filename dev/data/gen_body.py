import json
code = r'''
var start = currentProgram.getAddressFactory().getDefaultAddressSpace().getAddress(0x140001000L);
var end = currentProgram.getAddressFactory().getDefaultAddressSpace().getAddress(0x142f000000L);
var it = currentProgram.getListing().getInstructions(start, true);
var hits = new java.util.HashMap();
int n = 0;
while (it.hasNext() && n < 7000000) {
  var ins = it.next(); n++;
  if (ins.getAddress().compareTo(end) > 0) break;
  String s = ins.toString();
  if (s.indexOf("0x124]") >= 0) {
    var f = getFunctionContaining(ins.getAddress());
    String key = (f == null ? "no-fn" : f.getName());
    if (!hits.containsKey(key)) hits.put(key, new StringBuilder());
    hits.get(key).append(ins.getAddress().toString()).append(" ").append(s).append(" ; ");
  }
}
println("instructions=" + n);
var keys = new java.util.ArrayList(hits.keySet());
java.util.Collections.sort(keys);
for (var k : keys) { println(k + " :: " + hits.get(k).toString()); }
'''
open('dev/data/body2.json','w').write(json.dumps({"code": code, "program": "Overwatch.exe"}))
