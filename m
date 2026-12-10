Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F1DA606A687
	for <linux-firmware@archiver.kernel.org>; Thu, 10 Dec 2026 19:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QuJnw0FD
Received: by smtp.kernel.org (Postfix)
	id 116D11F00A04; Thu, 10 Dec 2026 19:29:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.51
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1796930956;
	b=ipthd2s+kZdrMzz8M51yCfAca40KFjRfM4Y6NXp1hmKUelG9Rf7mjoWiXuHMGbIRhogq
	 i4l9XWhj0Tjn/ljX2KkMh783ev0hTw1nNkuGjhy4s4/P50SFa0Z7QdWkLHfCRyonDzdt+
	 5McH84jcQ8E9g6xPZxlra49lAGd0Anxx+gENeWhcT0TtTntbfcByOECDFEC3dMe0hqHN3
	 N6WbaiynB+mvV3WLMAMl4CW0rlC63EFWFGfgHu+rz1lraz0DvRJoqW2BJkF3qRjsjBszG
	 5n1rIWucox19iYjKNehUDpq/cggSa0+pPqDvCglxgf2YWdC9RK+hRmd6lHizlowaSPg==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796930956;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:Content-Language:To:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=2nvng2b414VSzBFFtqRG+4sleQfC7wEbRQTTJSjBuTI=;
	b=qVaUXVWo2WbciPPkw/qWPiVQPGrxoYACEiOrfox75pA4M+qgCOSKvPX5IreJI+hWgbU8
	 TxWshmAMiNWiNba3lA8WRnB6mx+p1QibzhC61Wv28DPhr5ItYx9XL6+m9oF8l3mUoBSqK
	 yxyN+IiMESjDS1YINAMw/u8e/k6iwBQwAUneg7BL5kSbS9ibfai2lCYN8rH9T5YTaS20b
	 T6cBuAFJTTxUWQNsmF5J1sPSmxyEGuTR3rTfsPJ1g/20dy0CX8lg+ldN+z2ZGrHzcbjOU
	 ouI6i3cwDcTK+c1x0r8xVUthEo2h9gv0/KEQyPHbLY+kTpxYRQ6zhwaFw38EMQ0xLSA==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QuJnw0FD;
	dmarc=fail header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.51
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013051.outbound.protection.outlook.com [40.107.201.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 01D841F0092B
	for <linux-firmware@kernel.org>; Thu, 10 Dec 2026 19:29:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QuJnw0FD
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 01D841F0092B
Authentication-Results: smtp.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.kernel.org; spf=fail smtp.mailfrom=amd.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=trIiNv5dkND+H4e2iGb4Ax/7QojB1C0jpPmpfvTcm2PNJK/kDBo4QxQyj8q56COBqZlgqYfzKXo+qqwt4Mq4Reu5idy2mWn4T/ElOhSFkwL0g3wLWTs05bgRUB1tT+yIIKQOkc5o0QlNuDqSsHAjKR6rXoFh7ccYDls2N6qEF+gerLzohOjPlJvzhc2f8sGBdlcYruw7D3OBaHrQnUUQilG96PI5Vg2D0Dzp9faENkdkoP8qgC+TxpILAFYuFHcJrz7manM3wMb0+I2lgLDNUDpi7ZbY7HjLJU7c3I0cdHPV734kaSPLklipQ9Mf/LZlD5/IvkxZVbiRUM46DkZUjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2nvng2b414VSzBFFtqRG+4sleQfC7wEbRQTTJSjBuTI=;
 b=isAZKzTTHYnNsWBuxh+XSSmnUVDrVB2iI8yHaKmuNBCA3xc839TqDvO7kGuVVfEMe+RNgIG4+DQJsvOvXQwbTp90s0xbuW/hiKgtzeKGvfTsLNeCdwJJGRbmy0lEkL0BdxpEJmze7JwnbkH/1/Fd6gFdzxWuRrojyhrWMV5IzYCDc2LM3DifFq7ImJxdxA4dBFuav66J2VHP2sv6Pxdi6PaWFhXMU+5gBErTsm5Gab92ZDLfInn4eX+RNaP1FN71EnoHK1zB5ovjzBR4NE769n1wXyYWv7NqrlajKJbQF3nPMR2Ew2ZWkTfy6DoBViQ91wdsDnefzkQCCot3zSkhSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2nvng2b414VSzBFFtqRG+4sleQfC7wEbRQTTJSjBuTI=;
 b=QuJnw0FD2LjnhLeVuskfLVkICnCOHjcxW+xm5hXPoF9cGITEEoVxI/afag3/+iqE/hR+6xe8kldFwc6J8GJ6cuKpSdI84pvStiNRk1+rE+UMVJ9Z1eUOJI33CuCV08f9RvX4Fy+zBQI3GjdqXeJWApV3pl4Hmu8PwFjjK9Kq9rQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 MN0PR12MB6150.namprd12.prod.outlook.com (2603:10b6:208:3c6::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 19:29:12 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 19:29:11 +0000
Message-ID: <6d469498-734b-4c78-8d7e-00ab0942b552@amd.com>
Date: Thu, 10 Dec 2026 13:29:10 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] WHENCE: valid LicenseRef identifiers and a licence
 listing
Content-Language: en-US
To: Daniel Golle <daniel@makrotopia.org>, linux-firmware@kernel.org
References: <cover.1796930126.git.daniel@makrotopia.org>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <cover.1796930126.git.daniel@makrotopia.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH5P222CA0013.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:610:1ee::14) To DM4PR12MB5867.namprd12.prod.outlook.com
 (2603:10b6:8:66::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|MN0PR12MB6150:EE_
X-MS-Office365-Filtering-Correlation-Id: 24b17324-edd1-4253-5314-08df56f3de63
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|6133799003|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|260925021311599003|260925022911599003|56012099006|260925021911599003|261102123227099003|261026121527099003|261022115727099003|261026140227099003|261022105027099003|261028144727099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	eIyO7gwTxXCsSrdQc/EmuFQfeoKQx4HHXJr+MnzTSeFFVKyslcJK8re18s90+qiFQd2GdOsxktUGuDBtqGroi0JOI51cHt4v+H7hqA7CaEohDq+GZyqby9cKgzrbWZf5pdu9tyNvGzAmwy76uiQe4yCKL9ycLTgBH5TZ7xy3uxQJWqgfG9wKgv/klKmXe8/wsExeM4jj9VKQon8Olm7nBvA4nSb/ejO++oEtzcY0kbuM5m+WbxnU8s9p5Ct0S7B0JX+UbVkF8R+rWOhJS2rwySEBDUGB7GZgcMD7TIL5lfZfqbgPhqhvWc7+muUI3LOiX8FVWFzKruzM+cjNXOG6Dnf56prmE73J2zNNvNhV5z5LNXSlof5z9h0ZchlhKn+ggS20HlTdT9Cxf+66fKINleIa7VWhqXmVQP2LX3cEY54ij7qMTCJWbmrN6YSvFnrboKQedZr+GRjhCzXz1CtUdHH6G155mUAGKi4IgCFcwD8J1HLGjOOtX9kM5nTvpzHltIj1UMjFXZuxt6K1gfbghK1/7TY1hLFs9Cq8ZOQKGC6D5OFoc8AQWNRzG9CCi8HjpOw6Z9AeD7YLfYWoNz/9XwJ3PFOxNrXYyHFAVq29czFavZfVt57iGcWVapoVykRm
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5867.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(6133799003)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(260925021311599003)(260925022911599003)(56012099006)(260925021911599003)(261102123227099003)(261026121527099003)(261022115727099003)(261026140227099003)(261022105027099003)(261028144727099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T0xtTmYzS3ZQa0V4d3N2eDJsMXE0UFVzZzZVckZtTHp5K0tYcmc2N25rSzlE?=
 =?utf-8?B?RHRCOVZWWHhWOXVqUzNxdTFFc1pNcU1WamNpMmNXZjBDSzJTZ1NsT3RxbVJ0?=
 =?utf-8?B?b2dhOHUrS1NhYmhpT1JrSmlFekJrU1BZTzNPcm9EZWVtTVJFbDBlNnNHd2sw?=
 =?utf-8?B?OEZDend5TnNsVm5ZZEpXVldHY1RiL2xFTzl0aDh6Y2pPTi9ZUVFpRVJRK1Js?=
 =?utf-8?B?M1dsNGtHeDErbXZzNUovV0JjTEw5dU9JTjlRNWlHM3hHd2JjcUZnQWtBMTA4?=
 =?utf-8?B?cG1UUHJuOXA0OGJsaUM1MmNHa3QxaDlQc1JYREpJY2xhWDk0Tll6Q25rdkho?=
 =?utf-8?B?emF5L0hJWlYvaWFrTWcxL3l0OURXT3F0OWZvS29KbEJ0SUYrU1FlbGJFdzhy?=
 =?utf-8?B?M25xZTJzREVxOU1mdGkrMDZDSFB4NURFQlZ5S3B0WC8vQ2l4aS95Z1RJaUhS?=
 =?utf-8?B?K1oyQkZYT1pIVzRaZ0RjQlNtRDlsTEUycmVQTWZnV2E0TEp2c3VMcmtXM0Ur?=
 =?utf-8?B?YloyZ1NlMklYQkJZV2x0MTVUTDJVaHYwcVQ5Tm44SHZHUHZZYmlDMnpkdnM2?=
 =?utf-8?B?eXlXazg1aUVBTDNTelZ3bWNXdUJ1Q1FTcStrRnZIcmo3WWFDS2JDNlp0UUNo?=
 =?utf-8?B?MVpwcFdZV1Q1MG1YNlR2N1ZsdlFLNURENTROaG9DaFdKa2VuRlY2bklOY0k2?=
 =?utf-8?B?KzhVNmQ5K2tvaUk3UHRjK0NQelNlWkNFZG5mam1UY0p6ZE90Z0EwQlgxdmFt?=
 =?utf-8?B?K3hUd1FBZDVjZ3k1N2ZkM3BBOXNHYXBlSk1WYXNLdW9YNGllVlNVY0Z4T3d6?=
 =?utf-8?B?clc4YVpnYlhHeVprR2x4eWIvVkhES241Z0JkTFNzdGorcUVlOFVnYS9pWlVo?=
 =?utf-8?B?UGlKaURQREJ4NUE5NENxWUtiSGN4bG5MVHhENTIvUC9SMnJRdjFmN2tER1lp?=
 =?utf-8?B?YUZJcUtDMzVONGw0ZmlnWWwxU1dLNVF4c0hQSVVrWWJYSlo3ckZIdEhMN1hG?=
 =?utf-8?B?cFlBd082cWxzcEJOKzE1djQwdmZUSU80eGhER0tMUTRtTi9vZnVML0djdklr?=
 =?utf-8?B?aHhSS1pPN0lSVW55TkJpS21wbkp3c1BQZ1JTdDMvcXE1bVE5Q1dtU0xIOU81?=
 =?utf-8?B?Q1Q0d2FyUUtiUURiTGYzK0tLV2xHZ01xdWRhVThPN09TVEd3bEoyTVJFT1l3?=
 =?utf-8?B?c0VaUDBZekNCY1Y5dTRtdkd4MGQvdHF3bkNIcEFLSXNyWkZ3cTM2Rko2ekRM?=
 =?utf-8?B?ckg4bUhldHMwNVVNRGxqUTE0Ui9pVEhDb3Q1eUdlOC8wTmU3eTNEQU5Vck5B?=
 =?utf-8?B?NkRDcUs2cHBDelJCVzY3T3ZXSS9qdFUwNkxEMVNJUE5SSEZEdEpwbGVMT2lm?=
 =?utf-8?B?SWZJeUc0SHdyUlhJTk1YaFFvVXB0OTVDWDBuRTl1SWdLRHJvOGRZUUtTVkpK?=
 =?utf-8?B?MWNyR21YQkdId05oMHE2WTc3MnYvRnM1bnR0Y2F1SHF0UGJtNlpHT3BjR25u?=
 =?utf-8?B?V3BJZE54ZlIwT3h6ZG9VMXpJMk5ZUkdFb01NcitxRll0T2t6d0tHWVVqRjJr?=
 =?utf-8?B?ektOd2Rja1BvRm84UEFEczlEQ211SWVuS2pNaFUzNjBjdStSMTJLRlcvRG9D?=
 =?utf-8?B?ZzZDckFhVkMzVnlOTURyVWNPSHhiWWoxT2hzeEgrR2VSUWVXN05XWmdGM0FD?=
 =?utf-8?B?TWcxTE5Na0VBMmxXcklEelNWdHl4dVZiVzVrSVBGaC9oOWs1VW05SmpMUlRy?=
 =?utf-8?B?ZC9jbjZQeTRMMVEwbSt1L2x5dUg5NTZ2VDlibTZpckhzYW1ncWhJYkd5by9a?=
 =?utf-8?B?ckhESWd6SGJsbnZnTmJWZTF2R0FUU0xGdllpRnJvMGZGWDZMTGYvTmZ0NXg4?=
 =?utf-8?B?eEJBMFhjaDBCem96aUkrUktlM202Si95d09ZOFc5ZTFRcjNvRHVGRzRjSzRZ?=
 =?utf-8?B?cFZVOVlUSGtreGMwYmtIN3I5R3JLNnFsdGtjR0I3eTVQdHFoQktmanhSODJa?=
 =?utf-8?B?dHcxN3c2TVBVcTJqaUJBM295eFhjZWJnRmd6STQ1MURFL3lDeWdWRVhmaW1a?=
 =?utf-8?B?QWcwaGpPL1lnaU5CYVBUUFZiQWFtUVFQN3o4QnlqckNSbTNtQnFTVlZ6L1pI?=
 =?utf-8?B?NzIyMFNHZFM3dlMrSi9za2QraHhYb0JjMjBzRWtjcks0TG1nOGNQajcxTUUr?=
 =?utf-8?B?NjRuZ2pnS0poZFBOZlloREh6MEx3QVZnd1NWQTNVcnlxVGhrdTdYWnUvMzNT?=
 =?utf-8?B?WEJNZm9hZ0VjbjhveGRsSmpnZmVUVlh6RmhrMTN2OUU2QUpvY2ZnOTRtWEQ5?=
 =?utf-8?Q?ogmvGcE9+vwaB/4z3z?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 24b17324-edd1-4253-5314-08df56f3de63
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 19:29:11.9269
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: duAizP7/MFJ2otmsdCHonblQa6mfXxfjcW7uFIYIhlDEr7j6bO1SE3JK4fTLYLgNUojVatyzTPTnXKpCa32TPQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6150
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FORGED_SPF_HELO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MENTIONS_GIT_HOSTING,SPF_FAIL,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/26 13:18, Daniel Golle wrote:
> A distribution that splits linux-firmware into many packages wants each
> package to carry the licence of exactly the blobs it ships. OpenWrt
> builds about 150 packages from the tree and today uses a second parser
> for the section rules of WHENCE on the packaging side to get there:
> https://github.com/openwrt/openwrt/pull/27269
> 
> Review of that work showed that 26 of the LicenseRef identifiers in
> WHENCE are not valid SPDX: they contain "_", which SPDX does not allow
> after "LicenseRef-", so SPDX expression parsers reject them. Every
> LicenseRef identifier in WHENCE is the name of its file under LICENSES/,
> so patch 1 renames these 26 files, "_" becoming "-", and changes the
> Licence: lines and the identifiers on 148 lines of WHENCE to match.
> WHENCE is the only place in the tree that names these files; the
> scripts, the Makefile, the Dockerfile, the CI configuration, the
> documentation and contrib/ do not. Four more files under LICENSES/ have
> "_" in their names (LICENCE.ene_firmware, LICENCE.myri10ge_firmware,
> LICENCE.via_vt6656, LICENSE.qcom_yamato); their sections carry standard
> SPDX identifiers, and they keep their names.
> 
> Patch 2 makes check_whence.py report a LicenseRef identifier that
> contains a character SPDX does not allow, and one that names no file
> under LICENSES/.
> 
> Patch 3 adds "check_whence.py --list-licenses", which prints the path,
> the SPDX identifier and the LICENSES/ files of every File and RawFile
> entry, one tab-separated line per file:
> 
> brcm/BCM-0bb4-0306.hcd	LicenseRef-LICENCE.cypress	LICENSES/LICENCE.cypress
> 
> It reports only what WHENCE says: a file takes the Licence line that
> closes its section and the SPDX-License-Identifier line following it.
> With this series all 4850 files get at least one of the two fields; 12
> files have no SPDX identifier (eight aw88399 files and the
> qcdxkmsuc*.mbn files of four laptops), and 340 have an identifier and
> name no file under LICENSES/. Link entries are not listed; a link has
> the licence of its target. Without the option the script behaves as
> before, and it still accepts the file name pre-commit passes.
> 
> "make check" (pre-commit, all files) passes every hook on each of the
> three patches in the project's CI image
> registry.gitlab.com/kernel-firmware/linux-firmware.
> 
> The series was written with an LLM coding agent under my direction and
> reviewed by me.
> 
> Changes since v1:
> - patch 1: rename the 26 licence files and change the Licence: lines as
>    well, so that each identifier still names its file, as Mario
>    Limonciello asked for on merge request 1437, the robot's import of
>    patch 1 of v1:
>    https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/1437
> - patch 2: also report an identifier that names no file under LICENSES/
> - patch 3: no change
> - rebased onto current main
> 
> v1: https://lore.kernel.org/linux-firmware/cover.1796600803.git.daniel@makrotopia.org/
> 
> Cc: Mario Limonciello <mario.limonciello@amd.com>
> Signed-off-by: Daniel Golle <daniel@makrotopia.org>
> 
> Daniel Golle (3):
>    WHENCE: use valid SPDX LicenseRef identifiers
>    check_whence.py: check the LicenseRef identifiers
>    check_whence.py: add --list-licenses
> 
>   AGENTS.md                                     |   3 +
>   .../{LICENCE.adsp_sst => LICENCE.adsp-sst}    |   0
>   ...eros_firmware => LICENCE.atheros-firmware} |   0
>   ...adcom_bcm43xx => LICENCE.broadcom-bcm43xx} |   0
>   ...avium_liquidio => LICENCE.cavium-liquidio} |   0
>   ...lsio_firmware => LICENCE.chelsio-firmware} |   0
>   ...ICENCE.fw_sst_0f28 => LICENCE.fw-sst-0f28} |   0
>   ...ENCE.ibt_firmware => LICENCE.ibt-firmware} |   0
>   ...wifi_firmware => LICENCE.iwlwifi-firmware} |   0
>   ....mali_csffw_vpu => LICENCE.mali-csffw-vpu} |   0
>   ...ENCE.qat_firmware => LICENCE.qat-firmware} |   0
>   ...779g_pcie_phy => LICENCE.r8a779g-pcie-phy} |   0
>   ...ENCE.r8a779x_usb3 => LICENCE.r8a779x-usb3} |   0
>   ...ICENCE.ralink-a-mediatek-company-firmware} |   0
>   ...mware.txt => LICENCE.rtlwifi-firmware.txt} |   0
>   ...eros_ar3k => LICENSE.QualcommAtheros-ar3k} |   0
>   ..._ath10k => LICENSE.QualcommAtheros-ath10k} |   0
>   LICENSES/{LICENSE.amd_pmf => LICENSE.amd-pmf} |   0
>   ...ENSE.amlogic_vdec => LICENSE.amlogic-vdec} |   0
>   ...ICENSE.amphion_vpu => LICENSE.amphion-vpu} |   0
>   ...SE.hfi1_firmware => LICENSE.hfi1-firmware} |   0
>   LICENSES/{LICENSE.ib_qib => LICENSE.ib-qib}   |   0
>   ...ENSE.ice_enhanced => LICENSE.ice-enhanced} |   0
>   .../{LICENSE.intel_vpu => LICENSE.intel-vpu}  |   0
>   ...SE.ipu3_firmware => LICENSE.ipu3-firmware} |   0
>   ...xp_mc_firmware => LICENSE.nxp-mc-firmware} |   0
>   ...SE.sdma_firmware => LICENSE.sdma-firmware} |   0
>   WHENCE                                        | 296 +++++++++---------
>   check_whence.py                               | 116 +++++--
>   29 files changed, 247 insertions(+), 168 deletions(-)
>   rename LICENSES/{LICENCE.adsp_sst => LICENCE.adsp-sst} (100%)
>   rename LICENSES/{LICENCE.atheros_firmware => LICENCE.atheros-firmware} (100%)
>   rename LICENSES/{LICENCE.broadcom_bcm43xx => LICENCE.broadcom-bcm43xx} (100%)
>   rename LICENSES/{LICENCE.cavium_liquidio => LICENCE.cavium-liquidio} (100%)
>   rename LICENSES/{LICENCE.chelsio_firmware => LICENCE.chelsio-firmware} (100%)
>   rename LICENSES/{LICENCE.fw_sst_0f28 => LICENCE.fw-sst-0f28} (100%)
>   rename LICENSES/{LICENCE.ibt_firmware => LICENCE.ibt-firmware} (100%)
>   rename LICENSES/{LICENCE.iwlwifi_firmware => LICENCE.iwlwifi-firmware} (100%)
>   rename LICENSES/{LICENCE.mali_csffw_vpu => LICENCE.mali-csffw-vpu} (100%)
>   rename LICENSES/{LICENCE.qat_firmware => LICENCE.qat-firmware} (100%)
>   rename LICENSES/{LICENCE.r8a779g_pcie_phy => LICENCE.r8a779g-pcie-phy} (100%)
>   rename LICENSES/{LICENCE.r8a779x_usb3 => LICENCE.r8a779x-usb3} (100%)
>   rename LICENSES/{LICENCE.ralink_a_mediatek_company_firmware => LICENCE.ralink-a-mediatek-company-firmware} (100%)
>   rename LICENSES/{LICENCE.rtlwifi_firmware.txt => LICENCE.rtlwifi-firmware.txt} (100%)
>   rename LICENSES/{LICENSE.QualcommAtheros_ar3k => LICENSE.QualcommAtheros-ar3k} (100%)
>   rename LICENSES/{LICENSE.QualcommAtheros_ath10k => LICENSE.QualcommAtheros-ath10k} (100%)
>   rename LICENSES/{LICENSE.amd_pmf => LICENSE.amd-pmf} (100%)
>   rename LICENSES/{LICENSE.amlogic_vdec => LICENSE.amlogic-vdec} (100%)
>   rename LICENSES/{LICENSE.amphion_vpu => LICENSE.amphion-vpu} (100%)
>   rename LICENSES/{LICENSE.hfi1_firmware => LICENSE.hfi1-firmware} (100%)
>   rename LICENSES/{LICENSE.ib_qib => LICENSE.ib-qib} (100%)
>   rename LICENSES/{LICENSE.ice_enhanced => LICENSE.ice-enhanced} (100%)
>   rename LICENSES/{LICENSE.intel_vpu => LICENSE.intel-vpu} (100%)
>   rename LICENSES/{LICENSE.ipu3_firmware => LICENSE.ipu3-firmware} (100%)
>   rename LICENSES/{LICENSE.nxp_mc_firmware => LICENSE.nxp-mc-firmware} (100%)
>   rename LICENSES/{LICENSE.sdma_firmware => LICENSE.sdma-firmware} (100%)
> 
> 
> base-commit: d01aa34535fc64cd711bae618bd8edbc2b6c1e06

Patches 1 and 2 are merged, but they threaded really funny.
For some reason patch 3 didn't get forwarded to ther robot, maybe related.


