// Copyright (C) 2026 AHMADALIPARR
// SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
package com.example
{
    public final class Factory
    {
        public static function create(type:String, opts:Object = null):Entity
        {
            switch (type)
            {
                case "Player": return new Player(opts);
                case "Enemy": return new Enemy(opts);
                default: return null;
            }
        }
    }
}
