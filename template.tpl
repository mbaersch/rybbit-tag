___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "TAG",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "Rybbit (unofficial)",
  "categories": [
    "ANALYTICS"
  ],
  "brand": {
    "id": "mbaersch",
    "displayName": "mbaersch",
    "thumbnail": "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAEAAAABABAMAAABYR2ztAAAAMFBMVEUAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABaPxwLAAAAEHRSTlMA/YvSLk9urQAAAAAAAAAAwX6gVQAAAetJREFUeNrtlL1rFFEUxX/z5mtJBGfYRhDJWlhYxU4QNGMngjKYwnb9aKz0T7LRzpDC3iH2uk1EEGVACEswySC7mzUbZyxm3p23bxNLbXKbeffNmXvePe/cgbP43+El9VOd9v5SUS9cc/fhuNDLlWIyXvjKj7vA9afAoziOkwWKY8o+3HjTvfJkE7i2AEgggpzyxwbA6wVABBnIMWZ/7QLghQ0oIDEBr2zAFuQQSV5aOqRfQucj/JrqjepCYVbws+PxLcwKjABHMre7CxAstwC1Z1a4P0va5ppD9E1AzgjRr4lNAxDkfE1hPTcBodFF2YHvz3Y/zUn1+85nAVyeQjU4tNUcaoBXnaj2z0PdZrh08n2s6kPePeXCCk+aBMCJLMCoodD6VYVdQq2npn7uAofaeN8H+oa48+GES+reS2K5YpvDCZah++285Ps2RQnsPZe8SiyAW14tYNBudIZWBQzSx8COTUGvTT7MG+ZBDchkI8hkGgD8dyngojrSwaQDbE+adG2YT0EZ4s3aaQC8ASGgDNJoTsybcFSbVtTtiVPrAvAWVDvOQSZOrQtABUqsIORHqS5A2UPBVvPiIoZ51urlGAXarjIyO8C+/is54J+rkwMx3Gp2W9/Oigez2gzuAX6s+41jY8DP4t/EH/C6gFVw0f6/AAAAAElFTkSuQmCC"
  },
  "description": "Unofficial Rybbit tag: loads Rybbit (cloud or self-hosted) with optional consent check, pushes ready event with feature flags. Uses Rybbit API (identify, traits, pageview, events, replay).",
  "containerContexts": [
    "WEB"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "CHECKBOX",
    "name": "initEnabled",
    "checkboxText": "Initialize Rybbit (load script)",
    "simpleValueType": true,
    "defaultValue": false,
    "help": "Fire once per page, as early as possible, e.g. on 'Initialization - All Pages'. Firing it again is safe: script is only loaded once."
  },
  {
    "type": "GROUP",
    "name": "initGroup",
    "displayName": "Initialization",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "TEXT",
        "name": "siteId",
        "displayName": "Site ID",
        "simpleValueType": true,
        "valueHint": "e.g. 123 or 4a8f2c1e9b3d",
        "help": "siteId or data-site-id of your Rybbit snippet.",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "alwaysInSummary": true
      },
      {
        "type": "TEXT",
        "name": "scriptUrl",
        "displayName": "Script URL",
        "simpleValueType": true,
        "valueHint": "https://app.rybbit.io/api/script.js",
        "help": "Empty: https://app.rybbit.io/api/script.js. For a self-hosted instance, e.g. https://rybbit.example.com/api/script.js. Another URL also has to be added to permission 'Injects scripts' of this template.",
        "valueValidators": [
          {
            "type": "REGEX",
            "args": [
              "^\\s*(https://\\S+/script\\.js|\\{\\{.+\\}\\})?\\s*$"
            ],
            "errorMessage": "https:// URL ending with /script.js."
          }
        ]
      },
      {
        "type": "GROUP",
        "name": "consentGroup",
        "displayName": "Consent",
        "groupStyle": "ZIPPY_OPEN",
        "subParams": [
          {
            "type": "RADIO",
            "name": "consentMode",
            "displayName": "Consent check",
            "radioItems": [
              {
                "value": "none",
                "displayValue": "None (consent is handled by triggers or GTM's built-in consent checks)"
              },
              {
                "value": "gcm",
                "displayValue": "Read from Google Consent Mode"
              },
              {
                "value": "manual",
                "displayValue": "Set manually (e.g. from a variable)"
              }
            ],
            "simpleValueType": true,
            "defaultValue": "none",
            "help": "Without consent no script is loaded. On revoke, stored user ID is cleared and session replay stopped. Rybbit has no stop method: automatic tracking stays active until next page load."
          },
          {
            "type": "SELECT",
            "name": "gcmConsentType",
            "displayName": "Consent type",
            "macrosInSelect": false,
            "selectItems": [
              {
                "value": "analytics_storage",
                "displayValue": "analytics_storage"
              },
              {
                "value": "ad_storage",
                "displayValue": "ad_storage"
              },
              {
                "value": "functionality_storage",
                "displayValue": "functionality_storage"
              },
              {
                "value": "personalization_storage",
                "displayValue": "personalization_storage"
              },
              {
                "value": "security_storage",
                "displayValue": "security_storage"
              },
              {
                "value": "ad_user_data",
                "displayValue": "ad_user_data"
              },
              {
                "value": "ad_personalization",
                "displayValue": "ad_personalization"
              }
            ],
            "simpleValueType": true,
            "defaultValue": "analytics_storage",
            "help": "If consent is granted later on same page, Rybbit is loaded via consent listener.",
            "enablingConditions": [
              {
                "paramName": "consentMode",
                "paramValue": "gcm",
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "manualConsent",
            "displayName": "Consent granted",
            "simpleValueType": true,
            "valueHint": "{{Rybbit Consent}}",
            "help": "Treated as granted for true, 1, \"true\", \"granted\" or \"yes\". To react to a later consent decision, fire this tag again (e.g. on a CMP's consent event).",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ],
            "enablingConditions": [
              {
                "paramName": "consentMode",
                "paramValue": "manual",
                "type": "EQUALS"
              }
            ]
          }
        ]
      },
      {
        "type": "GROUP",
        "name": "eventsGroup",
        "displayName": "Events to dataLayer",
        "groupStyle": "ZIPPY_OPEN",
        "subParams": [
          {
            "type": "CHECKBOX",
            "name": "readyEventEnabled",
            "checkboxText": "Push event when Rybbit is ready",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "rybbit.onReady: after tracking config and feature flags are loaded."
          },
          {
            "type": "TEXT",
            "name": "readyEventName",
            "displayName": "Event name",
            "simpleValueType": true,
            "valueHint": "rybbit_ready",
            "enablingConditions": [
              {
                "paramName": "readyEventEnabled",
                "paramValue": true,
                "type": "EQUALS"
              }
            ],
            "defaultValue": "rybbit_ready"
          },
          {
            "type": "CHECKBOX",
            "name": "readyEventFlags",
            "checkboxText": "Add feature flags (rybbit_flags)",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "rybbit.flags(): object with flag keys and values, e.g. for A/B tests in GTM. Empty if site uses no feature flags.",
            "enablingConditions": [
              {
                "paramName": "readyEventEnabled",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          }
        ]
      }
    ],
    "enablingConditions": [
      {
        "paramName": "initEnabled",
        "paramValue": true,
        "type": "EQUALS"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "actionsGroup",
    "displayName": "Actions",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "userEnabled",
        "checkboxText": "User",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "rybbit.identify / setTraits / clearUserId"
      },
      {
        "type": "GROUP",
        "name": "grpUser",
        "displayName": "",
        "groupStyle": "NO_ZIPPY",
        "subParams": [
          {
            "type": "RADIO",
            "name": "userAction",
            "displayName": "Action",
            "radioItems": [
              {
                "value": "identify",
                "displayValue": "Identify"
              },
              {
                "value": "traits",
                "displayValue": "Set traits"
              },
              {
                "value": "clear",
                "displayValue": "Clear user ID (logout)"
              }
            ],
            "simpleValueType": true,
            "defaultValue": "identify"
          },
          {
            "type": "TEXT",
            "name": "userId",
            "displayName": "User ID",
            "simpleValueType": true,
            "valueHint": "{{User ID}}",
            "help": "Stored in localStorage. Avoid names or email addresses.",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ],
            "enablingConditions": [
              {
                "paramName": "userAction",
                "paramValue": "identify",
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "SIMPLE_TABLE",
            "name": "userTraits",
            "displayName": "Traits",
            "simpleTableColumns": [
              {
                "defaultValue": "",
                "displayName": "Key",
                "name": "key",
                "type": "TEXT",
                "valueValidators": [
                  {
                    "type": "NON_EMPTY"
                  }
                ]
              },
              {
                "defaultValue": "",
                "displayName": "Value",
                "name": "value",
                "type": "TEXT"
              }
            ],
            "newRowButtonText": "Add trait",
            "enablingConditions": [
              {
                "paramName": "userAction",
                "paramValue": "clear",
                "type": "NOT_EQUALS"
              }
            ]
          }
        ],
        "enablingConditions": [
          {
            "paramName": "userEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "pageviewEnabled",
        "checkboxText": "Track pageview",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "rybbit.pageview: for single page apps without automatic pageviews."
      },
      {
        "type": "CHECKBOX",
        "name": "eventEnabled",
        "checkboxText": "Track event",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "rybbit.event"
      },
      {
        "type": "TEXT",
        "name": "eventName",
        "displayName": "Event name",
        "simpleValueType": true,
        "valueHint": "e.g. signup",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "enablingConditions": [
          {
            "paramName": "eventEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "eventProperties",
        "displayName": "Properties",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Key",
            "name": "key",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Value",
            "name": "value",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add property",
        "enablingConditions": [
          {
            "paramName": "eventEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "replayEnabled",
        "checkboxText": "Session replay",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "rybbit.startSessionReplay / stopSessionReplay. Requires session replay in site settings."
      },
      {
        "type": "RADIO",
        "name": "replayAction",
        "displayName": "Action",
        "radioItems": [
          {
            "value": "start",
            "displayValue": "Start"
          },
          {
            "value": "stop",
            "displayValue": "Stop"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "start",
        "enablingConditions": [
          {
            "paramName": "replayEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      }
    ],
    "help": "Actions run in this order: user, pageview, event, session replay. They are buffered while Rybbit is loading. Without consent or before the init tag has fired they are dropped: use tag sequencing if an action tag can fire before the init tag."
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

const addConsentListener = require('addConsentListener');
const callInWindow = require('callInWindow');
const copyFromWindow = require('copyFromWindow');
const createQueue = require('createQueue');
const encodeUriComponent = require('encodeUriComponent');
const getType = require('getType');
const injectScript = require('injectScript');
const isConsentGranted = require('isConsentGranted');
const logToConsole = require('logToConsole');
const makeString = require('makeString');
const Object = require('Object');
const setInWindow = require('setInWindow');
const templateStorage = require('templateStorage');

const dataLayerPush = createQueue('dataLayer');

const LOG_PREFIX = '[Rybbit tag]';
const DEFAULT_SCRIPT_URL = 'https://app.rybbit.io/api/script.js';

// templateStorage is shared by all tags of this template on a page. It keeps
// loading and consent state across tag executions.
const KEY_REQUESTED = 'scriptRequested';
const KEY_LOADED = 'scriptLoaded';
const KEY_BUFFER = 'buffer';
const KEY_LISTENER = 'consentListener';
const KEY_STOPPED = 'stoppedByConsent';
const KEY_DISABLED = 'optedOutOnLoad';
const KEY_REPLAY_STOPPED = 'replayStoppedByConsent';

let hasError = false;

/* ---------- helpers ---------- */

function log(msg, value) {
  if (value === undefined) {
    logToConsole(LOG_PREFIX + ' ' + msg);
  } else {
    logToConsole(LOG_PREFIX + ' ' + msg, value);
  }
}

function fail(msg, value) {
  hasError = true;
  log('ERROR: ' + msg, value);
}

// makeString() turns undefined into "undefined"; empty fields must stay empty.
function str(value) {
  return value === undefined || value === null ? '' : makeString(value);
}

function isSet(value) {
  return str(value).trim() !== '';
}

function isTruthy(value) {
  if (value === true || value === 1) return true;
  const s = str(value).trim().toLowerCase();
  return s === 'true' || s === 'granted' || s === '1' || s === 'yes';
}

// Values from variables keep their type (string, number, boolean, object).
function tableToObject(rows) {
  const result = {};
  (rows || []).forEach(function (row) {
    const key = str(row.key).trim();
    if (key === '') return;
    result[key] = row.value === undefined || row.value === null ? '' : row.value;
  });
  return result;
}

function hasKeys(obj) {
  return Object.keys(obj).length > 0;
}

/* ---------- Rybbit calls ---------- */

// script.js defines window.rybbit right away: a queueing stub until its config is loaded,
// then the real API. Both accept direct calls.
function isReady() {
  return getType(copyFromWindow('rybbit.event')) === 'function';
}

function invoke(method, args) {
  const path = 'rybbit.' + method;
  const a = args || [];
  if (a.length === 0) {
    return callInWindow(path);
  } else if (a.length === 1) {
    return callInWindow(path, a[0]);
  }
  return callInWindow(path, a[0], a[1]);
}

function callRybbit(method, args) {
  const a = args || [];
  if (templateStorage.getItem(KEY_STOPPED)) {
    log(method + '() dropped: consent revoked', a);
    return;
  }
  if (templateStorage.getItem(KEY_DISABLED)) {
    log(method + '() dropped: Rybbit was disabled by consent revoke while loading (until next page load)', a);
    return;
  }
  if (templateStorage.getItem(KEY_REQUESTED) && !templateStorage.getItem(KEY_LOADED)) {
    const buffer = templateStorage.getItem(KEY_BUFFER) || [];
    buffer.push({ method: method, args: a });
    templateStorage.setItem(KEY_BUFFER, buffer);
    log(method + '() buffered until Rybbit is loaded', a);
    return;
  }
  // Calls are only buffered while an init is loading; earlier ones would be
  // replayed after a later consent.
  if (!templateStorage.getItem(KEY_REQUESTED) || !isReady()) {
    log(method + '() dropped: Rybbit not initialized (no consent or init tag not fired yet)', a);
    return;
  }
  invoke(method, a);
  log(method + '() called', a);
}

function flushBuffer() {
  const buffer = templateStorage.getItem(KEY_BUFFER) || [];
  templateStorage.setItem(KEY_BUFFER, []);
  if (templateStorage.getItem(KEY_STOPPED)) {
    if (buffer.length > 0) log('consent revoked while loading: buffered calls dropped', buffer.length);
    return;
  }
  buffer.forEach(function (entry) {
    invoke(entry.method, entry.args);
    log('buffered ' + entry.method + '() called', entry.args);
  });
}

/* ---------- initialization ---------- */

function scriptUrl() {
  const base = isSet(data.scriptUrl) ? str(data.scriptUrl).trim() : DEFAULT_SCRIPT_URL;
  return base + '?siteId=' + encodeUriComponent(str(data.siteId).trim());
}

// Runs via rybbit.onReady once tracking config (and feature flags) are loaded.
function pushReadyEvent() {
  if (templateStorage.getItem(KEY_STOPPED)) return;
  const ev = { event: isSet(data.readyEventName) ? str(data.readyEventName).trim() : 'rybbit_ready' };
  if (data.readyEventFlags) {
    const flags = getType(copyFromWindow('rybbit.flags')) === 'function' ? callInWindow('rybbit.flags') : {};
    ev.rybbit_flags = getType(flags) === 'object' ? flags : {};
  }
  dataLayerPush(ev);
  log('dataLayer push', ev);
}

function load(done) {
  if (!templateStorage.getItem(KEY_REQUESTED)) {
    if (getType(copyFromWindow('rybbit')) !== 'undefined') {
      log('Rybbit was already loaded by other code: init skipped');
      templateStorage.setItem(KEY_REQUESTED, true);
      templateStorage.setItem(KEY_LOADED, true);
      done(true);
      return;
    }
    templateStorage.setItem(KEY_REQUESTED, true);
  }
  const url = scriptUrl();
  // Cache token: script is only injected once per page.
  injectScript(url, function () {
    if (!templateStorage.getItem(KEY_LOADED)) {
      templateStorage.setItem(KEY_LOADED, true);
      if (templateStorage.getItem(KEY_STOPPED)) {
        // script.js has seen __RYBBIT_OPTOUT__ and installed a no-op API.
        templateStorage.setItem(KEY_DISABLED, true);
      } else if (data.readyEventEnabled) {
        callInWindow('rybbit.onReady', pushReadyEvent);
      }
      log('script loaded', url);
      flushBuffer();
    }
    done(true);
  }, function () {
    log('ERROR: script could not be loaded', url);
    done(false);
  }, url);
}

function revokeConsent() {
  if (!templateStorage.getItem(KEY_REQUESTED) || templateStorage.getItem(KEY_STOPPED)) return;
  templateStorage.setItem(KEY_STOPPED, true);
  if (!templateStorage.getItem(KEY_LOADED)) {
    // Checked by script.js when it runs: Rybbit is then disabled for this page.
    setInWindow('__RYBBIT_OPTOUT__', true, true);
    log('consent revoked while loading: Rybbit will not track on this page');
    return;
  }
  if (templateStorage.getItem(KEY_DISABLED) || !isReady()) return;
  const replayActive = getType(copyFromWindow('rybbit.isSessionReplayActive')) === 'function' &&
    callInWindow('rybbit.isSessionReplayActive') === true;
  if (replayActive) {
    invoke('stopSessionReplay');
    templateStorage.setItem(KEY_REPLAY_STOPPED, true);
  }
  // Removes the user ID stored by identify() in localStorage.
  invoke('clearUserId');
  // script.js has no stop method: its automatic tracking stays active until next page load.
  log('consent revoked: user ID cleared' + (replayActive ? ', session replay stopped' : '') +
    ', Rybbit calls of this template are dropped');
}

function grantConsent(done) {
  const finished = done || function () {};
  if (!templateStorage.getItem(KEY_STOPPED)) {
    load(finished);
    return;
  }
  templateStorage.setItem(KEY_STOPPED, false);
  if (!templateStorage.getItem(KEY_LOADED)) {
    setInWindow('__RYBBIT_OPTOUT__', false, true);
    log('consent granted again while loading');
    load(finished);
    return;
  }
  if (templateStorage.getItem(KEY_DISABLED)) {
    log('consent granted again: Rybbit tracks again with next page load');
  } else {
    if (templateStorage.getItem(KEY_REPLAY_STOPPED)) {
      templateStorage.setItem(KEY_REPLAY_STOPPED, false);
      invoke('startSessionReplay');
    }
    log('consent granted again: tracking resumes');
  }
  finished(true);
}

function hasConsent() {
  if (data.consentMode === 'gcm') return isConsentGranted(data.gcmConsentType);
  if (data.consentMode === 'manual') return isTruthy(data.manualConsent);
  return true;
}

function startInit(done) {
  if (!isSet(data.siteId)) {
    fail('site ID is missing');
    done(false);
    return;
  }
  if (data.consentMode === 'gcm' && !templateStorage.getItem(KEY_LISTENER)) {
    templateStorage.setItem(KEY_LISTENER, true);
    addConsentListener(data.gcmConsentType, function (consentType, granted) {
      if (granted) {
        grantConsent();
      } else {
        revokeConsent();
      }
    });
  }
  if (hasConsent()) {
    grantConsent(done);
  } else {
    log('no consent: Rybbit not loaded');
    revokeConsent();
    done(true);
  }
}

/* ---------- actions ---------- */

function userAction() {
  const traits = tableToObject(data.userTraits);
  if (data.userAction === 'clear') {
    callRybbit('clearUserId');
  } else if (data.userAction === 'traits') {
    if (hasKeys(traits)) {
      callRybbit('setTraits', [traits]);
    } else {
      fail('setTraits skipped: no traits');
    }
  } else if (!isSet(data.userId)) {
    fail('identify skipped: user ID is required');
  } else {
    const args = [str(data.userId).trim()];
    if (hasKeys(traits)) args.push(traits);
    callRybbit('identify', args);
  }
}

function runActions() {
  if (data.userEnabled) userAction();

  if (data.pageviewEnabled) callRybbit('pageview');

  if (data.eventEnabled) {
    if (isSet(data.eventName)) {
      const props = tableToObject(data.eventProperties);
      const args = [str(data.eventName).trim()];
      if (hasKeys(props)) args.push(props);
      callRybbit('event', args);
    } else {
      fail('event skipped: event name is required');
    }
  }

  if (data.replayEnabled) {
    callRybbit(data.replayAction === 'stop' ? 'stopSessionReplay' : 'startSessionReplay');
  }
}

/* ---------- main ---------- */

// Init first, so actions of the same tag are buffered while the script loads.
let initResult;
let actionsDone = false;

function finish() {
  if (initResult === undefined || !actionsDone) return;
  if (initResult && !hasError) {
    data.gtmOnSuccess();
  } else {
    data.gtmOnFailure();
  }
}

if (data.initEnabled) {
  startInit(function (success) {
    initResult = success;
    finish();
  });
} else {
  initResult = true;
}

runActions();
actionsDone = true;
finish();


___WEB_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "logging",
        "versionId": "1"
      },
      "param": [
        {
          "key": "environments",
          "value": {
            "type": 1,
            "string": "debug"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "access_globals",
        "versionId": "1"
      },
      "param": [
        {
          "key": "keys",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "dataLayer"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "rybbit"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "__RYBBIT_OPTOUT__"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "rybbit.pageview"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "rybbit.event"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "rybbit.identify"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "rybbit.setTraits"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "rybbit.clearUserId"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "rybbit.startSessionReplay"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "rybbit.stopSessionReplay"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "rybbit.isSessionReplayActive"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "rybbit.onReady"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "rybbit.flags"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "inject_script",
        "versionId": "1"
      },
      "param": [
        {
          "key": "urls",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "https://app.rybbit.io/api/script.js*"
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "access_consent",
        "versionId": "1"
      },
      "param": [
        {
          "key": "consentTypes",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "analytics_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "functionality_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "personalization_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "security_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_user_data"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_personalization"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "access_template_storage",
        "versionId": "1"
      },
      "param": []
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]


___TESTS___

scenarios:
- name: Init loads script with site ID
  code: |-
    let finishLoad;
    mock('injectScript', function (url, onSuccess, onFailure, cacheToken) {
      injected.push(url);
      finishLoad = onSuccess;
    });

    runCode(initData);

    assertThat(injected).isEqualTo(['https://app.rybbit.io/api/script.js?siteId=81']);
    assertApi('gtmOnSuccess').wasNotCalled();
    finishLoad();
    assertApi('gtmOnSuccess').wasCalled();
- name: Self-hosted script URL and encoded site ID
  code: |-
    initData.scriptUrl = ' https://rybbit.example.com/api/script.js ';
    initData.siteId = ' a b ';

    runCode(initData);

    assertThat(injected).isEqualTo(['https://rybbit.example.com/api/script.js?siteId=a%20b']);
- name: Script load error fails tag
  code: |-
    mock('injectScript', function (url, onSuccess, onFailure) {
      onFailure();
    });

    runCode(initData);

    assertApi('gtmOnFailure').wasCalled();
- name: Missing site ID fails tag
  code: |-
    initData.siteId = ' ';

    runCode(initData);

    assertThat(injected).isEqualTo([]);
    assertApi('gtmOnFailure').wasCalled();
- name: Actions are buffered while loading and run in documented order
  code: |-
    let finishLoad;
    mock('injectScript', function (url, onSuccess) {
      injected.push(url);
      finishLoad = onSuccess;
    });
    initData.replayEnabled = true;
    initData.replayAction = 'start';
    initData.eventEnabled = true;
    initData.eventName = 'signup';
    initData.eventProperties = [{key: 'plan', value: 'pro'}, {key: 'seats', value: 3}];
    initData.pageviewEnabled = true;
    initData.userEnabled = true;
    initData.userAction = 'identify';
    initData.userId = ' u-1 ';
    initData.userTraits = [];

    runCode(initData);
    runCode({eventEnabled: true, eventName: 'other tag'});
    assertThat(calls).isEqualTo([]);

    simulateScript();
    finishLoad();
    assertThat(calls).isEqualTo([
      ['identify', 'u-1'],
      ['pageview'],
      ['event', 'signup', {plan: 'pro', seats: 3}],
      ['startSessionReplay'],
      ['event', 'other tag']
    ]);
    assertApi('gtmOnSuccess').wasCalled();
- name: Actions after load call rybbit directly
  code: |-
    runCode(initData);
    runCode({pageviewEnabled: true, replayEnabled: true, replayAction: 'stop'});

    assertThat(calls).isEqualTo([['pageview'], ['stopSessionReplay']]);
- name: Actions before init are dropped
  code: |-
    runCode({eventEnabled: true, eventName: 'early'});
    runCode(initData);

    assertThat(calls).isEqualTo([]);
    assertThat(injected).isEqualTo(['https://app.rybbit.io/api/script.js?siteId=81']);
- name: Identify with traits, set traits, clear user ID
  code: |-
    runCode(initData);
    runCode({userEnabled: true, userAction: 'identify', userId: 'u-1', userTraits: [{key: 'plan', value: 'pro'}]});
    runCode({userEnabled: true, userAction: 'traits', userTraits: [{key: 'seats', value: 3}]});
    runCode({userEnabled: true, userAction: 'clear', userTraits: [{key: 'ignored', value: 1}]});

    assertThat(calls).isEqualTo([
      ['identify', 'u-1', {plan: 'pro'}],
      ['setTraits', {seats: 3}],
      ['clearUserId']
    ]);
- name: Invalid input is skipped and fails tag
  code: |-
    runCode(initData);
    runCode({userEnabled: true, userAction: 'identify', userId: '', eventEnabled: true, eventName: ' ',
      pageviewEnabled: true});
    runCode({userEnabled: true, userAction: 'traits', userTraits: []});

    assertThat(calls).isEqualTo([['pageview']]);
    assertApi('gtmOnFailure').wasCalled();
- name: Ready event with feature flags
  code: |-
    initData.readyEventEnabled = true;
    initData.readyEventName = 'rybbit_ready';
    initData.readyEventFlags = true;

    runCode(initData);

    assertThat(dataLayer).isEqualTo([{event: 'rybbit_ready', rybbit_flags: {checkout: 'variant-b', banner: true}}]);
- name: Ready event without flags
  code: |-
    initData.readyEventEnabled = true;
    initData.readyEventName = '';

    runCode(initData);

    assertThat(dataLayer).isEqualTo([{event: 'rybbit_ready'}]);
- name: GCM without consent does not load, consent granted later loads
  code: |-
    initData.consentMode = 'gcm';
    initData.gcmConsentType = 'analytics_storage';
    initData.eventEnabled = true;
    initData.eventName = 'before consent';
    let listener;
    mock('isConsentGranted', function (type) {
      return false;
    });
    mock('addConsentListener', function (type, fn) {
      listener = fn;
    });

    runCode(initData);
    assertThat(injected).isEqualTo([]);
    assertApi('gtmOnSuccess').wasCalled();

    listener('analytics_storage', true);
    assertThat(injected).isEqualTo(['https://app.rybbit.io/api/script.js?siteId=81']);
    assertThat(calls).isEqualTo([]);
- name: Manual consent false does not load
  code: |-
    initData.consentMode = 'manual';
    initData.manualConsent = 'denied';

    runCode(initData);

    assertThat(injected).isEqualTo([]);
    assertThat(win.__RYBBIT_OPTOUT__).isEqualTo(undefined);
- name: Revoked consent clears user ID, stops replay and drops actions
  code: |-
    initData.consentMode = 'manual';
    initData.manualConsent = true;
    runCode(initData);
    replayActive = true;

    initData.manualConsent = false;
    runCode(initData);
    runCode({pageviewEnabled: true});
    assertThat(calls).isEqualTo([['stopSessionReplay'], ['clearUserId']]);

    initData.manualConsent = 'granted';
    runCode(initData);
    runCode({pageviewEnabled: true});
    assertThat(calls).isEqualTo([['stopSessionReplay'], ['clearUserId'], ['startSessionReplay'], ['pageview']]);
- name: Revoke without active replay only clears user ID
  code: |-
    initData.consentMode = 'manual';
    initData.manualConsent = true;
    runCode(initData);
    initData.manualConsent = false;
    runCode(initData);
    initData.manualConsent = true;
    runCode(initData);

    assertThat(calls).isEqualTo([['clearUserId']]);
- name: Consent revoked while loading sets opt-out and drops actions
  code: |-
    let finishLoad;
    mock('injectScript', function (url, onSuccess) {
      injected.push(url);
      finishLoad = onSuccess;
    });
    initData.consentMode = 'manual';
    initData.manualConsent = true;
    initData.pageviewEnabled = true;
    initData.readyEventEnabled = true;
    runCode(initData);

    runCode({initEnabled: true, siteId: '81', consentMode: 'manual', manualConsent: false});
    assertThat(win.__RYBBIT_OPTOUT__).isEqualTo(true);
    simulateScript();
    finishLoad();

    runCode({initEnabled: true, siteId: '81', consentMode: 'manual', manualConsent: true});
    runCode({eventEnabled: true, eventName: 'after regrant'});
    assertThat(calls).isEqualTo([]);
    assertThat(dataLayer).isEqualTo([]);
- name: Consent granted again while loading resets opt-out
  code: |-
    let finishLoad;
    mock('injectScript', function (url, onSuccess) {
      injected.push(url);
      finishLoad = onSuccess;
    });
    initData.consentMode = 'manual';
    initData.manualConsent = true;
    runCode(initData);
    initData.manualConsent = false;
    runCode(initData);
    initData.manualConsent = true;
    runCode(initData);
    runCode({pageviewEnabled: true});

    assertThat(win.__RYBBIT_OPTOUT__).isEqualTo(false);
    simulateScript();
    finishLoad();
    assertThat(calls).isEqualTo([['pageview']]);
- name: Rybbit loaded by other code is used directly
  code: |-
    win.__RYBBIT_OPTOUT__ = false;
    simulateScript();
    runCode(initData);
    runCode({pageviewEnabled: true});

    assertThat(injected).isEqualTo([]);
    assertThat(calls).isEqualTo([['pageview']]);
setup: |-
  // templateStorage is shared per page; every scenario starts without state
  const templateStorage = require('templateStorage');
  templateStorage.clear();

  let win = {};
  let dataLayer = [];
  let injected = [];
  let calls = [];
  let replayActive = false;

  const initData = {
    initEnabled: true,
    siteId: '81',
    consentMode: 'none',
    readyEventEnabled: false
  };

  // Mimics script.js: no-op API with opt-out, otherwise API with onReady and flags.
  const simulateScript = function () {
    const optedOut = win.__RYBBIT_OPTOUT__ === true;
    const record = function (name) {
      return function (a, b) {
        if (optedOut) return;
        const call = [name];
        if (a !== undefined) call.push(a);
        if (b !== undefined) call.push(b);
        calls.push(call);
      };
    };
    win.rybbit = {
      pageview: record('pageview'),
      event: record('event'),
      identify: record('identify'),
      setTraits: record('setTraits'),
      clearUserId: record('clearUserId'),
      startSessionReplay: record('startSessionReplay'),
      stopSessionReplay: record('stopSessionReplay'),
      isSessionReplayActive: function () { return replayActive; },
      flags: function () { return optedOut ? {} : {checkout: 'variant-b', banner: true}; },
      onReady: function (fn) { if (!optedOut) fn(); }
    };
  };

  mock('setInWindow', function (path, value, override) {
    if (!override && win[path] !== undefined) return false;
    win[path] = value;
    return true;
  });

  mock('copyFromWindow', function (path) {
    const parts = path.split('.');
    let obj = win;
    for (let i = 0; i < parts.length; i++) {
      if (obj === undefined || obj === null) return undefined;
      obj = obj[parts[i]];
    }
    return obj;
  });

  mock('callInWindow', function (path, a, b) {
    const method = path.split('.')[1];
    return win.rybbit[method](a, b);
  });

  mock('createQueue', function (name) {
    return function (obj) {
      dataLayer.push(obj);
    };
  });

  mock('injectScript', function (url, onSuccess, onFailure, cacheToken) {
    injected.push(url);
    if (!win.rybbit) simulateScript();
    onSuccess();
  });


___NOTES___

Created on 07.12.2026, 23:04:30


