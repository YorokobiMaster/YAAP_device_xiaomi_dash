/*
 * Copyright (C) 2026 YorokobiMaster
 * SPDX-License-Identifier: Apache-2.0
 */

package me.sandai.chargingspeed;

import android.os.RemoteException;
import android.os.ServiceManager;

import me.sandai.chargingspeed.ui.ChargingSpeedSwitch;
import vendor.lineage.health.IFastCharge;

public final class ChargingSpeedSettingsProvider extends ChargingSpeedSwitch {
    private static IFastCharge getService() {
        return IFastCharge.Stub.asInterface(
                ServiceManager.checkService(IFastCharge.DESCRIPTOR + "/default"));
    }

    @Override
    protected int getMode() throws RemoteException {
        IFastCharge service = getService();
        return service != null ? service.getFastChargeMode() : 0;
    }

    @Override
    protected boolean setMode(int mode) throws RemoteException {
        IFastCharge service = getService();
        return service != null && service.setFastChargeMode(mode) == mode;
    }
}
