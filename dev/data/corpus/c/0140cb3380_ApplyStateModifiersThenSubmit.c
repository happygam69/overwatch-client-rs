
// Applies the body's state modifiers, then submits the mover physics command. Called by the
// statescript temporary-modifier path.

void ApplyStateModifiersThenSubmit(longlong param_1)

{
  if (*(longlong *)(param_1 + 0x1ad8) != 0) {
    ApplyStateModifiers();
                    // WARNING: Subroutine does not return
    SubmitMoverPhysicsCommand(param_1);
  }
  return;
}

