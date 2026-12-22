import type { Options } from "@wdio/types";
import { globalConfig } from "./wdio.conf.base";

const RUNTIME_ENV: string = process.env.RUNTIME_ENV || "local";

const chromeStable: Record<string, any> = {
    maxInstances: 5,
    browserName: "chrome",
    // No browserVersion: use the installed Chrome, and download one only if it is missing
};


if (RUNTIME_ENV == "CI") {
    chromeStable["goog:chromeOptions"] = {
        args: ["--no-sandbox", "--disable-dev-shm-usage", "--headless"],
    };
    chromeStable.maxInstances = 1;
}

globalConfig.capabilities = [chromeStable];

export const config: Options.Testrunner = globalConfig;