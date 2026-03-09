# Decision Journal

## Initial State
- Date: 2026-03-08
- Starting fresh implementation

## Problems and Decisions

### Decision 1: Tailwind CSS CDN Usage
- **Problem**: Need modern styling with smooth transitions
- **Decision**: Use Tailwind CSS CDN for styling to save space and enable modern UI features
- **Rationale**: CDN approach eliminates need for build step and keeps file small

### Decision 2: Menu Expand/Collapse Timing
- **Problem**: Menu should stay visible 1 second after mouse leaves
- **Decision**: Use `setTimeout` with `clearTimeout` on mouse enter events
- **Rationale**: Allows smooth user interaction without abrupt menu hiding

### Decision 3: File Size Optimization
- **Problem**: Must stay under 4096 bytes
- **Decision**: Minimize whitespace, use concise variable names, inline all CSS/JS
- **Rationale**: Every byte counts; no external CSS/JS files, everything self-contained

### Decision 4: Menu Button Positioning
- **Problem**: Hamburger menu needs to be in TOP RIGHT corner (not offset from dialog)
- **Decision**: Use `fixed top-10 right10` for absolute position in top-right of viewport
- **Rationale**: Fixed positioning ensures menu stays in top-right regardless of scroll