import json,sys
addr=sys.argv[1]
code = '''
var refs = currentProgram.getReferenceManager().getReferencesTo(currentProgram.getAddressFactory().getDefaultAddressSpace().getAddress(''' + addr + '''L));
for (var r : refs) {
  var from = r.getFromAddress();
  var f = getFunctionContaining(from);
  println(from.toString() + " " + r.getReferenceType().toString() + " " + (f == null ? "no-fn" : f.getName()));
}
println("end");
'''
open('dev/data/refs.json','w').write(json.dumps({"code": code, "program": "Overwatch.exe"}))
