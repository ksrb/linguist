import Component from '@glimmer/component';
import { tracked } from '@glimmer/tracking';
import { on } from '@ember/modifier';

// A sample toolpath preview. The program below is deliberately written at
// column zero so the fixture exercises line-anchored Gerber heuristics.
const DEFAULT_PROGRAM = `
G00 X0 Y0
G01 X10 Y10 F120
G02 X20 Y20 I5 J5
G03 X30 Y10 I5 J-5
`;

interface GcodePreviewSignature {
  Args: {
    program?: string;
  };
}

export default class GcodePreview extends Component<GcodePreviewSignature> {
  @tracked program = this.args.program ?? DEFAULT_PROGRAM;

  get lines(): string[] {
    return this.program.split('\n').filter((line) => line.trim().length > 0);
  }

  reset = (): void => {
    this.program = DEFAULT_PROGRAM;
  };

  <template>
    <section class="gcode-preview">
      <ol>
        {{#each this.lines as |line index|}}
          <li data-index={{index}}>{{line}}</li>
        {{/each}}
      </ol>
      <button type="button" {{on "click" this.reset}}>Reset</button>
    </section>
  </template>
}
