// Copyright (C) 2026 AHMADALIPARR
// SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
package com.example
{
    import flash.display.Sprite;
    import flash.display.Stage;
    import flash.events.Event;

    public class Main extends Sprite implements IUpdatable
    {
        private var stage:Stage;
        protected var alive:Boolean = true;
        public static const VERSION:String = "1.0.0";

        public function init(stage:Stage):void
        {
            // Frame 1
            super.init();
            this.stage = stage;
            setupListeners();
        }

        private function setupListeners():void
        {
            stage.addEventListener(Event.ENTER_FRAME, onEnterFrame);
        }

        private function onEnterFrame(e:Event):void
        {
            update();
            render();
        }

        protected function update():void
        {
            assert(this.alive == true, "Entity must be alive");
        }

        // render omitted for brevity
    }
}
