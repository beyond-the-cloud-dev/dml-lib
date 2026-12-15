import { createMarkdownRenderer } from 'vitepress';

// Both versions of every example were compiled and tested in a scratch org.
// Do the same when you change them.
const examples = [
    {
        library: 'DML Lib',
        repo: 'dml-lib',
        prompt: 'Save an account with its contacts. If one fails, save nothing.',
        skill: 'dml-lib-unit-of-work',
        before: {
            thought: 'All or nothing. I need a savepoint, an ID copied to each contact and a rollback when something fails.',
            code: `Savepoint start = Database.setSavepoint();

try {
    insert customer;

    for (Contact person : contacts) {
        person.AccountId = customer.Id;
    }

    insert contacts;
} catch (DmlException error) {
    Database.rollback(start);
    throw error;
}`
        },
        after: {
            thought: 'All or nothing. DML Lib links the contacts to the account and saves everything in one transaction.',
            code: `new DML()
    .toInsert(customer)
    .toInsert(
        DML.Records(contacts)
            .withRelationship(Contact.AccountId, customer)
    )
    .commitTransaction();`
        }
    }
];

export default {
    async load() {
        const md = await createMarkdownRenderer(process.cwd());
        const render = ({ thought, code }) => ({
            thought,
            lines: code.split('\n').length,
            html: md.render('```apex:no-line-numbers\n' + code + '\n```')
        });

        return {
            title: 'Your AI agent can write DML Lib code',
            intro: 'Add the free skills, and Claude Code, Cursor, Codex or GitHub Copilot knows the library.',
            installLink: '/ai-skills#install',
            examples: examples.map(example => ({
                ...example,
                before: render(example.before),
                after: render(example.after)
            }))
        };
    }
};
