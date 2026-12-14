Sort multi-item lists alphabetically by default, in code and in prose (docs, tickets, PRs, replies): object keys (nested too), type/interface members, destructuring patterns, hook return objects, locale JSON blocks, CSS properties in styled-components, and any other list whose order carries no meaning.

**Keep the order when it carries meaning:** steps and sequences, ranked lists (most severe first, a recommendation first), chronology, lists read by position (columns a consumer parses by index, function arguments), and CSS where the cascade depends on order (a shorthand before its longhand).

**Why:** Patrick's standing convention; he asks for it in review.

**How to apply:** do it proactively in new code and text. When adding to an existing list that isn't sorted (e.g. an enum kept in gate order), leave it unsorted and place the new item by the list's own logic; don't re-sort it. Linters and formatters usually don't sort CSS, so do it by hand: keep a leading typography/mixin line (`${Typography.Subtitle1}`) first, then A→Z within each rule or nested selector block, and each interpolated `css\`…\`` fragment sorts on its own.
