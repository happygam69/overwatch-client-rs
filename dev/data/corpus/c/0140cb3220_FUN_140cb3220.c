
void FUN_140cb3220(longlong param_1)

{
  if (*(longlong *)(param_1 + 0x1ad8) != 0) {
    ApplyStateModifiers();
                    // WARNING: Subroutine does not return
    SubmitMoverPhysicsCommand(param_1);
  }
  return;
}

