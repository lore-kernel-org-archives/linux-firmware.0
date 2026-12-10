Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00689606A31A
	for <linux-firmware@archiver.kernel.org>; Thu, 10 Dec 2026 19:52:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1/G9wTiO
Received: by smtp.kernel.org (Postfix)
	id E5F811F00A04; Thu, 10 Dec 2026 19:51:59 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.22
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1796932319;
	b=tA5dqFGvWL3cyyPGX4p+BwzH8zLTRqDrOX9BoOEa4diKLnJM1A8mHpCO8axD82S1zWAa
	 iKkB1ma3iBTxLZZX5t3HE7Qyfk39lCenrMsv/1zJtBAlvjnZ8TASOjojux3LWKGYQ1OB+
	 +Mdmsq3xsvO/1KVeuc+heEtVtQMTfsWCIusaSgGrqhAsXsRGzyUtlR03JzIOEpZcTgEjc
	 LtixtUvIdaB5yv1dQmeNLB7ZC3ZUkcK+uxYcbEl8DTWBk9jgKDhfofGKh8PwSiClN3mge
	 LLzYbymssaPwILEmalsJRudtMDWQ3LW4hd8eBCntJ54WLgx5adVBFegq0ZaAI/FfOTQ==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796932319;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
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
	bh=b78Xn/IRKOxK4u70zCPgIRwUT5wKliG+f1oKYbalGOg=;
	b=f0wKBFo98FIASi9dPFe5xjNyDGaiItjfuGZvdQkSg457pb1Fq+qDo4pJEVvcEgzBDqvp
	 s4FcbLbO/Bf/hSLcGh0lNWPWV3GPjfCUHyBrpmPiva1JwKkFhTcWa6K0e1zKv3AA/F+En
	 pUEWrMB/1gGTZvWnHNrzyz9RpKMAuZfgWutx+SBqaUMpdUd/RNFlfjfnzmj7zwSO/WtUe
	 VVOV5yHYlRaLi5H6HRtUFT4/rgAPXF0WUBFxeMFq5IfWZfE6kFdSpORNrGW9YAiYI6PqS
	 4lR4NaMuTSvUPDpX14b87PPUmCK8dFTAq0G999HLTZ8Sr1R/jlM2wFN+0/YqC6qB7xg==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="1/G9wTiO";
	dmarc=fail header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.22
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010022.outbound.protection.outlook.com [52.101.61.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 07F621F00936
	for <linux-firmware@kernel.org>; Thu, 10 Dec 2026 19:51:58 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1/G9wTiO
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 07F621F00936
Authentication-Results: smtp.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.kernel.org; spf=fail smtp.mailfrom=amd.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HD6QDd8eP0Uwf9xSb5rZsWZYp8iUJglwcHdc28ZLvrXvB92xZfmG3Xn4D9u3X+bB1vP403OjpPWpsc4ahiiSxu0P44ZlaDQ2AYwNiKavVnVCuVjmCkdnQ8q5rBJnPFPx0azjOzezhPo9fXCBT4pEE38txxr7azbe6e4F8fLUhnmDiaK8awypMdH5CTxMcXMAl1uJePXUUJEXzwOjGjmN7UQ94ekvQDYVyfNQXF77pRjk1hZlpAcQk9THQVllrj3FnU1NOD7R/rBknnNmtg6mNhcMzH2ylMPB8D9C4OQaZxOYVkIspRSr9VMoi1GVtk+P34u8O1R9d+6apvY9V8pj4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b78Xn/IRKOxK4u70zCPgIRwUT5wKliG+f1oKYbalGOg=;
 b=OkkxfPHS5q+EPSUvzFfY+2yOlsc/dsneZQMpS8iDWSFQzCVM1bOdY4hQFBNOOitdvNTirsylgpyLgNlnk0UPdGzrwKkQ0Y5QDZk6uHP3sgRreKZVtAY5FxIk4HXYmraConkRjFCycFwHIWeQgQJ/cqbwcinD4suicCg/dpq92+qPRlXbQ2+NnDcsoSp9SvGsMBccAkNDRTwBbi7xteafTvpSxfrZwcr1q8PohF62+0MhbiEo64VrGMIOTjVF/04lvSi9CW+eI9poettm4pOGAk6K6K0mic7/b1M0rOd/2sCpdYfhfokYOdQ8HAF7tDzjPgton6YnEYgWCdnw3FeEPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b78Xn/IRKOxK4u70zCPgIRwUT5wKliG+f1oKYbalGOg=;
 b=1/G9wTiOTJi8BAnEQQvxgPfAD77pzljC9XUNBNvJQIcvUzMV6Qa10jDAyhl9O7hbP6a1J1x1G8c2ZMh52cEmgIXzUmhFNHJBb7UsdzpAiEXbolD7m+x6Yt3AjNrHcJsGNPe3nYtCfqmijEFnQPrETgDhw8lq29SNorbVjWwQjEY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 SJ2PR12MB8159.namprd12.prod.outlook.com (2603:10b6:a03:4f9::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 19:51:56 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 19:51:54 +0000
Message-ID: <c1f6c317-59a2-4041-80b7-ea12170e27b7@amd.com>
Date: Thu, 10 Dec 2026 13:51:53 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] WHENCE: valid LicenseRef identifiers and a licence
 listing
Content-Language: en-US
To: Daniel Golle <daniel@makrotopia.org>
Cc: linux-firmware@kernel.org
References: <cover.1796930126.git.daniel@makrotopia.org>
 <6d469498-734b-4c78-8d7e-00ab0942b552@amd.com>
 <179693200564.2252815.8715901591275091337@makrotopia.org>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <179693200564.2252815.8715901591275091337@makrotopia.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH8P221CA0001.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:610:25c::27) To DM4PR12MB5867.namprd12.prod.outlook.com
 (2603:10b6:8:66::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|SJ2PR12MB8159:EE_
X-MS-Office365-Filtering-Correlation-Id: f01b1da8-df08-4e57-bed5-08df56f70a96
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|11063799006|4143699003|261009223027099003|22082099003|18002099003|261026140227099003|56012099006|10067099003|261022105027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	/X/ycdo5ajp6pQ4J3HqfxYX/BHbXQcvI8UMr2RL4VMT6oG8ZftZQSx5FfVSZOR3RvoBnGQgQupe6WpiA7Qt8LtJHAUf8q5S3nCgSq7G+ML7zzhhfbD0xXorBX0lxyx3r714botQCR6/9eshfOmoRIA6izRLBRIfZLb4rsUDGMMMHcrxUO9HhuF1wO4eJrLwLpD0A1Qm5lCAxm7BzaiXH0ZCps3M9migCZlZDSjUvzIvIr/3QI3RCiz4HQ3RJj0V4lp1hrGAeRJmXHJ+0ojEnSHg10peuaYrlR4mmgtrblkjWViutzXF0HOTZrm13g/FxZF9iVQ/Sb1GbSHBpZ9RYq5tEvSEfvt9PAX5x0idfCqhN0x7bMQyYsHL3lYnJsPIjQoj1DIB0lr97nn3P4C10KxXSyQDHWUIW9YNNP/e61ojTa/K7TnEZYWtNPAUOj7XBOi3R1319zV7Oq7zXZW58AOORBZfAkt4sFkHI5Eqd5dLVdbWYEcVY99eDIEp/KG/+o4uTPhVofvL179CBQMiviIj0W4tBa4RwPnmu5CBWVcD0lnN2xQ/Sl35tg1SigWDE06lkRecl7uqRXsPN2D3PoDbQV7+mc4sdOknvYt81ZxlT8IBoKHtubT5vj05KcNVSDpgMiU9ub5A2W0Vnfh3xA4nyIVKS2MTtyjUfeejweFY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5867.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(261026140227099003)(56012099006)(10067099003)(261022105027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NE1xZTluYzlJVUxSYVpZb1pEcENrYjlBWUVtODZQcHpyL2NRbW42SmtCd29M?=
 =?utf-8?B?eXBRbjlZMnFkeUQ0UzJocG05Rm41cTJVNjBKTi9NcFV6VDhLZW1wby84eVhD?=
 =?utf-8?B?R3VOWlhIK29xVmg0TDdZNXBmUEo2ZTdIU0ZVY1BpblhkN0xZcVR5OUlkaG9M?=
 =?utf-8?B?M3VHUkpqWDBmRkZKdUl4SnZxOHpqTjNqMS9pY09PVWRFUDg2aVh2Qm1XTnpM?=
 =?utf-8?B?NTNCUEF5bXVKdlh3cldTOUN4VkoyMkNSYSswRGErY1VlakJpUjQ2VStweHJa?=
 =?utf-8?B?K0JUNkJkQW4yNWxxUzY4c0R3cGxLSGFtSm9zQUpBZWVlWVRIcVM3MExWZzZ0?=
 =?utf-8?B?Mys3LzFGRUtjUi93SzlrMEpCL3lBOUVRTUtQZ0plTmQwTU8yZGR0dGdid3R5?=
 =?utf-8?B?T1ZKRGhGSVJUWjgrWkgxTU1TOENTOXlnK21rOFd0N0JrWlVSZ0FQOVMzUzR3?=
 =?utf-8?B?cE5Fc2NmK2o5WDdUU1BDRXMzRzBCY1J5L3dRRkJxZTBEVm1lTFRZY29wSDh3?=
 =?utf-8?B?eWdXbVp1dFpFVTZpZjltRG5kbGV3d3JiTEVBTU5JMi9wZ0ZEeGs1eGxYVlBS?=
 =?utf-8?B?bURpdFZwL1UrR3J4VEVKcHpta0tEb0I3NWVDTFpLN1JCSUZOVVBEcXp4Y3Ja?=
 =?utf-8?B?Ri9oYXhGdDlJQkZxbmo0UU53WEZUTXl0M0VBU1Ixc0lOMW43eFpTaEtxRGVn?=
 =?utf-8?B?Y1N5MzlscjRmdUVlOSs4bUtvM3hVTi9MMjFUL1dyQ1VVMTZDc21Sb2xXN1dn?=
 =?utf-8?B?eksra3k1RjNMVUhpVnZwL1pST2k5UWs4eEJ0VGR2aDcySU5VSko4UFp1N2xU?=
 =?utf-8?B?NjM4RlJPZHRSNjZrUWZXWWE3TUlRZ1pLS3ozV1lvNkJRdStwUXBMZVRwUFVQ?=
 =?utf-8?B?WlZzRy9OUSt5S3IyQkFlVjFHa2xXcldWaURRWjAybUdyMndlT0hsY3pHUmxh?=
 =?utf-8?B?QWtXNW8yVndmSHBoTHkvV1NVM3Jqb1M2dGdicktJck5DNURNeEpBZk1lY3hZ?=
 =?utf-8?B?SllYYjVMemJyNjRhQXk4K2JPc1NtRG9OTXZ6WEhaY2tUY3o5aWtFN3hvUkhM?=
 =?utf-8?B?SFY4RkFWTHZVVWozWGp3VE9yZEpHUUd5bWlzWVlDTWVNbFF0OWl2L3BIVHM4?=
 =?utf-8?B?blloM1RKNmR6U0tJMDcyMWFieGc3dFBwVXEyMDJPQ1FPcytPeWhKSERGQ0s1?=
 =?utf-8?B?UmJtazdwdyt0VlRBV3JGRGdhYWZMdVFvVDFXT3hRekxHaVdvWmdQbjRsMzUr?=
 =?utf-8?B?RjZSODQ1RXZvZk95WlgzZ3hZMjFtOW9PT1dOOTJRVGt0RDZEY0IzRlUvdUdP?=
 =?utf-8?B?dFpOZVdyUTFZS1Jsd3BRNjhLTm9vWGd2RHZmdHZWSkF2WnY4Y2RpOG51QkdN?=
 =?utf-8?B?QStCVldHa09XUUtOMGVPelZRY1JGYkszdFJudFRkVmpBM3VqaDJacDJGR0JX?=
 =?utf-8?B?WXhuUHRFSmJYL0V2TDN1Z0Z3SW1CUjFjTWRVNjVHTktjb0F2TU9JUDJPU1Fz?=
 =?utf-8?B?K3I2bDNaam03RWlhck0xeGdMZ21NYXdRdXlZWnkvOWRIdm1hTXlNWjZVZWFY?=
 =?utf-8?B?eDdsa1FGQWpvK0JiSnFXdW91Ui9JV09lSHdkYUhqbnl1UWgxZDdrQnlydFNW?=
 =?utf-8?B?VW9xUjNQenhIUXdBc3B2RGtPaUdQVFZMNEJodCt0NjVaRjh6dHZiRWFBdith?=
 =?utf-8?B?NGovRjhuY3RzYUsrWGkralZWbWJ3NERYQUgzdmpXMXBwbnRqZUwwNjdtZmJw?=
 =?utf-8?B?N3JYbDF5b1k3RFQ0U2dIcHdhQ2wyL0V4S1MxV3h2ZTczdnFDVE0xZWpYZWJx?=
 =?utf-8?B?WW9YMzVYQ245Z2VBVTI4VXkxNGYraVVOY3dLOTRyYk50Uis1Y003dDVSVllp?=
 =?utf-8?B?MEpNWEZja241eHFpdFRmMkszbllRaTZUOVRKRngrYXdJVy9vR2U3bFg2cjNy?=
 =?utf-8?B?QWZIdWt1eFR2K1QzVXJjUy9pTjV3K1ZlT0VIMzQ4bmsxSlVBejZDTnp2cWRB?=
 =?utf-8?B?d3JEVWVzUVZlWlV2aGkxcFBXUlBCV0ZneS9YR3pyYzQ2L2toRlc2NzBTRSs0?=
 =?utf-8?B?bm4zdDlJQXpPeW41b3FMc2xWZGN5aEd5NUtCTm1rOVM3NzdBWFFxUjFJZS9S?=
 =?utf-8?B?c3VDOTJDRTIwWWJXRFIxcmdaVzlEZTdHdFJLNlJpUDJkaWlHVGZMa0FDbXEz?=
 =?utf-8?B?QUNiT3RMSHd4Q2xKeVhNSklMU2ZReXl0NTJTR3ZCOG5WNkpiTW4wV01vYi9F?=
 =?utf-8?B?UXhGVVYrbVVCN20xcEprZzVHNlI4aFBGT21XWDIzK0hrdHovbDJQMWhjVUJw?=
 =?utf-8?Q?iQKZFH9e/WaE/gKZkB?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f01b1da8-df08-4e57-bed5-08df56f70a96
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 19:51:54.6292
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 11UHZ/fSkXXEh1/UN5yaA7Q0Qr8F7SbLrsKxxLXrKbRu6Kid97Z3r7+7PrQH7R1C5twvXbGgfwNRR/7sZds7AQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8159
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FORGED_SPF_HELO,
	HEADER_FROM_DIFFERENT_DOMAINS,SPF_FAIL,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/26 13:47, Daniel Golle wrote:
> Hi Mario,
> 
> On Thu, Dec 10, 2026 at 01:29:10PM -0600, Mario Limonciello wrote:
>> Patches 1 and 2 are merged, but they threaded really funny.
>> For some reason patch 3 didn't get forwarded to ther robot, maybe
>> related.
> 
> Thank you for merging them.
> 
> Patch 3 depends on patch 2: its diff uses the lines patch 2 adds to
> check_whence.py as context. As far as I can tell from
> contrib/process_linux_firmware.py, the robot applies each mail on its
> own on top of main, so patch 3 did not apply and no merge request was
> created. Patch 3 of v1 went the same way. The other patches each became
> a merge request of their own, which probably explains the odd
> threading.
> 
> With patch 2 in main, patch 3 applies as it is. I will resend it on its
> own tomorrow, and send dependent patches one at a time in future.

Thanks.  Normally threading works. It could be a robot problem.  The 
whole thing is a rube goldberg machine hobbled together that mostly works.

I'll merge it in Gitlab when patch 3 shows up.

Thanks,
