import * as Layer from "effect/Layer";

import * as DeviceSerial from "./device/deviceSerial.ts";
import * as WardDeviceKeeper from "./device/wardDeviceKeeper.ts";

/** Every Annex service, merged into the server's runtime layer through one seam. */
export const AnnexLayer = Layer.mergeAll(WardDeviceKeeper.layer, DeviceSerial.layer);
