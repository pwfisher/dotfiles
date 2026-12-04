---
name: chrome-emulation-ask-the-user
description: Browser-testing limits; you can't enable device emulation or use the user's tabs; synthetic touch input is worthless; iframe and React Query tricks to reach states
metadata:
  type: reference
---
**Emulation:** open the URL in your own tab, then ask Patrick to enable emulation on it. There is no tool for it; `resize_window` sometimes yields a mobile layout and sometimes a narrow desktop (~500px floor), and a maximized window ignores it.

**Tabs the user opened are invisible.** The MCP tab group lists only tabs you created; there is no way to adopt one.

**Under emulation, input doesn't work.** CDP `Input.dispatchMouseEvent` times out after 30s, so `computer` clicks and hovers fail. Hand-dispatched `PointerEvent`/`TouchEvent` either don't open a chart tooltip or open one that never paints. Use emulation only for what the DOM can measure (layout, widths, overflow, computed styles, canvas pixels). For real taps, ask the user and record the result as theirs. Never report a synthetic-event result as verification.

**Narrow viewport with no help:** inject a same-origin iframe via the javascript tool:
`<iframe src={location.href} style="position:fixed;top:0;left:0;width:420px;height:800px;z-index:2147483647">`
`await` its `load`, drive `contentDocument` (hide `nextjs-portal`, click controls), `zoom` on its region. Media queries evaluate against the iframe width, so the layout is real. Not a substitute for touch.

**Forcing a React Query refetch failure:** walk a DOM node's `__reactFiber$` parents to the `QueryClientProvider` `client` prop, reroute XHR/fetch URLs matching the endpoint (e.g. `/search/`) to a 404, then `client.refetchQueries({ type: 'active' })`. Dispatching focus/visibilitychange doesn't refetch inside `staleTime`.
