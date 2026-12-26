/**
 * Formatter sample for the changes in prettier-plugin-apex 2.3.0, 2.4.0, and 3.0.0.
 * Each comment names the version and the changelog entry that the code below it uses.
 */
public with sharing class PrettierApexFeatures {
	// 3.0.0: empty interfaces, enums, classes, constructors, methods, and initializers print as {}
	public interface Marker {}

	public enum Placeholder {}

	public class FeatureException extends Exception {}

	public class EmptyMembers {
		public EmptyMembers() {}

		public void doNothing() {}
	}

	static {}

	{}

	// 3.0.0: a property with empty accessors can fit on one line
	public Integer emptyAccessors { get {} set {} }

	// 2.3.0: the empty line after an ignored node in a class declaration stays
	// prettier-ignore
	private Map<String,Integer>    ignoredLimits = new Map<String,Integer>{ 'queries'=>100,'dml'=>150 };

	private Integer memberAfterIgnoredNode;

	// 2.3.0: multiline string literals keep their content verbatim
	public String multilineStrings(String firstName) {
		String greeting = '''
      Hello ${firstName},
         This indentation must not change.
      It's a "quoted" word, and this is a backslash: \\
    '''.template(
			new Map<String, Object>{ 'firstName' => firstName }
		);
		String closerOnLastLine = '''
  first line
  second line''';
		System.debug('''
      passed straight into a call
    ''');
		return greeting + closerOnLastLine;
	}

	// 2.3.0: the SOQL FORMULA() function, with the formula printed verbatim
	public void soqlFormula() {
		Opportunity[] revenueGaps = [SELECT Id FROM Opportunity WHERE FORMULA('Amount - ExpectedRevenue') > 100];
		Opportunity[] slowDeals = [
			SELECT Id, Name, Amount, StageName
			FROM Opportunity
			WHERE (FORMULA('LastModifiedDate - CreatedDate') > 10 OR StageName = 'Closed Won') AND FORMULA('Amount + ExpectedRevenue') >= 10000
			ORDER BY CloseDate
		];
	}

	// 2.3.0: the SOQL WITH Identifier(key = value, ...) form
	public List<Account> soqlWithKeyValues(Id recordId) {
		return [
			SELECT Id, RecordVisibility.VisibilityAttribute
			FROM Account
			WHERE Id = :recordId
			WITH RecordVisibilityContext(maxDescriptorPerRecord = 100, supportsDomains = true, supportsDelegates = true)
		];
	}

	// 2.3.0: standalone comments before WITH clauses stay where they are
	public void soqlCommentsBeforeWith() {
		Account[] enforced = [
			SELECT Id, Name
			FROM Account
			// comment before WITH SECURITY_ENFORCED
			WITH SECURITY_ENFORCED
		];
		Account[] asUser = [
			SELECT Id, Name
			FROM Account
			/* comment before WITH USER_MODE */
			WITH USER_MODE
		];
		Account[] asSystem = [
			SELECT Id, Name
			FROM Account
			// comment before WITH SYSTEM_MODE
			WITH SYSTEM_MODE
		];
	}

	// 2.3.0: trailing comments on the last field of a SOSL RETURNING clause stay inside the parentheses
	public List<List<SObject>> soslTrailingComments(String searchTerm) {
		return [
			FIND :searchTerm
			IN ALL FIELDS
			RETURNING
				Account(
					Id,
					Name // trailing line comment on the last field
				),
				Contact(Id, LastName /* trailing block comment on the last field */)
		];
	}

	// 2.4.0: the SOQL SET OPTIONS clause
	public List<Account> soqlSetOptions(String accountName) {
		Database.QueryOptions queryOptions = Database.QueryOptions.builder().withDataspace('default').withHonorEmptyStrings(true).withExplicitNamespace(true).build();
		return [SELECT Id, Name FROM Account WHERE Name = :accountName LIMIT 10 SET OPTIONS :queryOptions];
	}

	// 3.0.0: a long right-hand side breaks after the = operator
	public void longRightHandSides(Account record) {
		String skippedMessage =
			'The scheduled synchronization finished, but it skipped some records because the external system did not return a matching identifier. Review the log for details.';
		record.Description =
			record.Name +
			' was reviewed by ' +
			UserInfo.getName() +
			' on ' +
			String.valueOf(Date.today()) +
			' and it needs a follow-up call from the account team before the renewal date.';
		Contact primaryContact = new Contact(
			AccountId = record.Id,
			LastName = 'Unnamed contact',
			Description = 'This contact was created automatically because the account did not have a primary contact when it was reviewed.'
		);
	}

	// 3.0.0: declarators go on separate lines when one of them has a value
	public void multipleDeclarators() {
		Integer lowest = 0,
			highest = 100,
			middle;
		Integer width, height;
	}

	// 3.0.0: ?? is formatted like the other binary operators, and mixed precedence gets parentheses
	public void mixedOperators(Boolean isActive, Boolean isVerified, Boolean isAdministrator, Integer total, Integer size) {
		Boolean allowed = (isActive && isVerified) || isAdministrator;
		Boolean comparison = (total < size) == isActive;
		Integer halfOfProduct = (total * size) / 2;
		Integer shifted = total << (size + 1);
		Integer bits = (total & size) | 4;
		String displayName =
			UserInfo.getFirstName() ??
			UserInfo.getLastName() ??
			UserInfo.getUserName() ??
			UserInfo.getUserEmail() ??
			UserInfo.getName() ??
			UserInfo.getUserId() ??
			UserInfo.getProfileId() ??
			'Unknown user of this organization';
		Boolean longCondition =
			(isActive && isVerified && total > 0 && size > 0) || (isAdministrator && total >= size && UserInfo.getUserType() == 'Standard' && UserInfo.getProfileId() != null);
	}

	// 3.0.0: a binary return value that breaks goes inside parentheses
	public Boolean canArchive(Account record) {
		return (
			record.AnnualRevenue == null &&
			record.NumberOfEmployees == null &&
			record.ParentId == null &&
			record.Website == null &&
			record.Phone == null &&
			record.OwnerId == UserInfo.getUserId()
		);
	}

	public String longConcatenation(String recordName, String stageName) {
		return (
			'The record ' +
			recordName +
			' moved to the stage ' +
			stageName +
			', and the owner of the record must confirm the new close date before the end of the current fiscal quarter.'
		);
	}

	// 3.0.0: method chains break with the Prettier member chain rules
	public String memberChains(String input) {
		String cleaned = input.trim()
			.toLowerCase()
			.replaceAll('\\s+', ' ')
			.replaceAll('[^a-z0-9 ]', '')
			.abbreviate(80)
			.capitalize()
			.removeStart('prefix')
			.removeEnd('suffix')
			.normalizeSpace();
		String fieldLabel = Schema.getGlobalDescribe()
			.get('Account')
			.getDescribe()
			.fields.getMap()
			.get('AnnualRevenue')
			.getDescribe()
			.getLabel()
			.toLowerCase()
			.abbreviate(40)
			.normalizeSpace();
		return cleaned + fieldLabel;
	}

	// 3.0.0: a last argument that is a collection initializer or a query is hugged
	public void hugLastArgument(Integer processedCount, Integer skippedCount, Integer failedCount, String namePattern) {
		System.debug(LoggingLevel.INFO, new Map<String, Integer>{
			'processedRecords' => processedCount,
			'skippedRecords' => skippedCount,
			'failedRecords' => failedCount,
			'totalRecords' => processedCount + skippedCount + failedCount
		});
		// 3.0.0 hugs a query in a method call, but not in a constructor such as this one
		Set<Id> recentIds = new Map<Id, Account>(
			[
				SELECT Id
				FROM Account
				WHERE Name LIKE :namePattern AND CreatedDate = LAST_N_DAYS:30 AND OwnerId = :UserInfo.getUserId() AND Industry != NULL AND AnnualRevenue > 0
				ORDER BY CreatedDate DESC
				LIMIT 200
			]
		).keySet();
		archiveAccounts('Archived by the scheduled cleanup job', [
			SELECT Id, Name
			FROM Account
			WHERE LastActivityDate < LAST_N_DAYS:365 AND OwnerId = :UserInfo.getUserId()
			ORDER BY LastActivityDate ASC
			LIMIT 200
		]);
	}

	private void archiveAccounts(String reason, List<Account> accounts) {}

	// 3.0.0: a statement or value that starts with a query keeps [ on the first line
	public void queryFirstStatements(Id accountId) {
		[
			SELECT Id, Name, Industry, AnnualRevenue, NumberOfEmployees
			FROM Account
			WHERE ParentId = :accountId AND Industry != NULL
			ORDER BY AnnualRevenue DESC NULLS LAST
			LIMIT 50
		].sort();
		Boolean hasOpenCases = [
			SELECT Id
			FROM Case
			WHERE AccountId = :accountId AND IsClosed = FALSE AND Priority = 'High' AND CreatedDate = LAST_N_DAYS:90 AND Origin = 'Web' AND OwnerId = :UserInfo.getUserId()
			LIMIT 1
		].size() > 0;
	}

	// 3.0.0: nested ternaries are indented like Prettier 3
	public String revenueBand(Decimal revenue) {
		return revenue == null
			? 'The revenue of this account is unknown'
			: revenue > 10000000
				? 'Strategic enterprise account'
				: revenue > 1000000
					? 'Large commercial account'
					: 'Small business account';
	}

	// 3.0.0: a parenthesized WHERE or HAVING group stays on one line when it fits, and indents when it does not
	public void parenthesizedQueryGroups() {
		Opportunity[] shortGroup = [SELECT Id FROM Opportunity WHERE IsClosed = FALSE AND (StageName = 'Prospecting' OR StageName = 'Qualification')];
		Opportunity[] longGroup = [
			SELECT Id
			FROM Opportunity
			WHERE
				IsClosed = FALSE
				AND (StageName = 'Prospecting'
					OR StageName = 'Qualification'
					OR StageName = 'Needs Analysis'
					OR StageName = 'Value Proposition'
					OR StageName = 'Id. Decision Makers'
					OR StageName = 'Perception Analysis')
		];
		AggregateResult[] shortHaving = [SELECT AccountId, SUM(Amount) total FROM Opportunity GROUP BY AccountId HAVING COUNT(Id) > 1 AND (SUM(Amount) > 1000000 OR COUNT(Id) > 10)];
		AggregateResult[] longHaving = [
			SELECT AccountId, SUM(Amount) total
			FROM Opportunity
			GROUP BY AccountId
			HAVING
				COUNT(Id) > 1
				AND (SUM(Amount) > 1000000
					OR COUNT(Id) > 10
					OR MAX(Amount) > 500000
					OR MIN(Amount) > 100000
					OR AVG(Amount) > 250000
					OR SUM(ExpectedRevenue) > 750000
					OR AVG(ExpectedRevenue) > 125000
					OR MAX(ExpectedRevenue) > 600000)
		];
	}

	// 3.0.0: a block comment stays next to the node that it follows
	public Integer commentPlacement(Integer total /* comment before the closing parenthesis of the parameters */) {
		Integer[] values = new List<Integer>{ total };
		Integer firstValue = values[0] /* comment after an array index */;
		for (Integer i = 0 /* comment in the init clause of the loop */; i < values.size(); i++) {
			firstValue += values[i];
		}
		if (firstValue > 0 /* comment before the closing parenthesis of the condition */) {
			return firstValue;
		}
		return total;
	}

	// 3.0.0: empty loops, when blocks, and catch blocks without finally print as {}
	public void emptyBlocks(Integer count, List<Account> accounts) {
		for (Integer i = 0; i < count; i++) {}
		for (Account record : accounts) {}
		while (count > 100) {}
		do {} while (count > 100);
		switch on count {
			when 1 {}
			when else {}
		}
		try {
			insert accounts;
		} catch (DmlException e) {}
	}

	// 3.0.0: empty if, else, try, and finally bodies do not change
	public void unchangedEmptyBlocks(Integer count) {
		if (count > 0) {
		} else {
		}
		try {
		} catch (Exception e) {
		} finally {
		}
	}
}