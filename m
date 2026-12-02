Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C80B5606A31A
	for <linux-firmware@archiver.kernel.org>; Wed,  2 Dec 2026 06:06:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=mTYDH70T
Received: by smtp.kernel.org (Postfix)
	id BCBF81F000C1; Wed,  2 Dec 2026 06:06:04 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.101
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1796191564;
	b=16KPsIbSiuQQdcy8asv5isG7dN3PyQgCvjowzTjWy4QEdjvxhObLs/qwL0r4Re415nPS
	 7vQwPB33UTELCt5jpHWglpchwkitHVv835muXQeZ6qrzCSsNQuoOOQpLYMIyo7RM3syrG
	 61yIqK6leg5Swr+g4L7WGNAIWoEZwjslf3iPEYCIXHjXQfCWXFygPQrxzB752ZIey8NiY
	 Vw2khHX9L+d9oTXAjsWxNCa0sgbN5wk3rG0qpDvjGLs8QuhyWtIFbzJvqEzcxsApeVfT1
	 AnENdFzP3PHk9V45Il3CqDGIxH6cHgEfQvXxC1ZZIIWXNl2pnj5ZkJGM7erGixImI9w==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796191564;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=GvdTC/URvJrZZ2hB+MACV06SqYxSEUcvfmm2GKKnXDg=;
	b=aY1ib95yW9bMnAlTKevwQljXskRxln2i8CNdTF5kBYL2rsaW4bzFShUP4vmH3tCf2nd6
	 hjhcNuI/geUcq++TtlQp0SKjZ6t1fUDDC63ePat8hWU7guu754N/7k1K+OxrStWinDeam
	 moKyIkS4BD+RHc/sAAVJFVLUQ7Bh85vZqk+W/PIavi445aO7sX6UOOvE7P8SxewkLC2I2
	 J0sL98TJMuOEkO8uB8q+ltIxuG22Zu5a1Vr23CR9uy5LUI022AHK8jPzUGl+BXUHiD2h+
	 oizOCGIUVFCF1NDnPuQ2F3tdxCjhmCM/ztugxD4deoGJWny4/sZeS7uPYq5Idv6vBiw==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=mTYDH70T;
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.101
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11023101.outbound.protection.outlook.com [40.107.44.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C66641F00893
	for <linux-firmware@kernel.org>; Wed,  2 Dec 2026 06:06:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=mTYDH70T
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org C66641F00893
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=amlogic.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h8w0vswRBXtZrxDSkUfHDhHSk6RJlTvbx7cXjFPgzBcQA9pIq20zNTMCzU+U2xLdKu63WIbdZBHaQAdi6bY4+kjafkm3eiC71FwdJBD/3ysN9r8pxElrOZMVfqyWWbOcY/1S3Ig2vl4hvzAQTEimLsczGzg+IcK6ji1a+ojlzTIz0YleQ/Yu57kSz8rgPHQP/OMJkzOlMAaXkwn+gYgDJNuwYd1Ra5eJ+uMNZoLLd3TI6T9b4TNkM4Ip9XOW+aLnMl11ZW83QWHt8xAuXMN0gxye0Gs7GdRbHvLBH9ETJkvLKKxo9JyOxwrl0iBykSyHImwVkPLtSaKUbBKnzPYOlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GvdTC/URvJrZZ2hB+MACV06SqYxSEUcvfmm2GKKnXDg=;
 b=hGRqOnCrDj9cxv/t+bbLvJ7wOoXYjLLLfElhwD6wOdLaKHkqMdiwkzB4tSGnvPwilEQwQ+cvqc9VY3KB8YVvn9FtsNdonYVs+yyUSjQ20QFgN/sftmcI1nfj3aCqVeV3iPpbKH5fuzLPcNxHkm2uFteLpfZPlHtixJ6iLAB41Z9ptYmPeMCxgu/RuOKn5Cvc+iclsPcfInYiD5fGVseaVzefIGcC2NqN2So8PqPB6J+7XadTFIooxNrmnFANVgyNJQRzeC0eEGrwommG5OJTfhNUyZNGp+NDYTM20E6crBkGqztP1o1hxRjmkh9p5u+1N0gvzLn+tuunHEG6+5rJeA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GvdTC/URvJrZZ2hB+MACV06SqYxSEUcvfmm2GKKnXDg=;
 b=mTYDH70TxniintZl3x8FREVzQucr058jrn6J3xL776jzXuFMSC/9eKC1sfJ92Ik4DBnvmv+fO2GYDoyLwXWT6aAEYvItPeRL2ldBBxBrY2czV6kfIDfLg32nHqfMDfjv3XyMeK678mmtt9VwBaaaRrgnTAWlktxk88XCoeXN/2baHa83pGVDUb72eFKZKjkM5G1c4u7yuHLsuqjCbt3YBuBwfRK51KW2xUmN/kbakXLdUwnlkXpB6KbjRzn6cRLP3YJMMN+3I4/Z3ihYaAtuvmmv60HvP3b6lrdNDR03ET/FFVkJA8GlWOMvqgRU68ETJdTB6x77ugKnI+1nXh6BRw==
Received: from JH0PR03MB9035.apcprd03.prod.outlook.com (2603:1096:990:7c::13)
 by TYZPR03MB7790.apcprd03.prod.outlook.com with HTTP via P2P; Wed, 2 Dec 2026
 06:06:00 +0000
Received: from JH0PR03MB9035.apcprd03.prod.outlook.com
 ([fe80::77d4:2931:4c4e:1cee]) by JH0PR03MB9035.apcprd03.prod.outlook.com
 ([fe80::77d4:2931:4c4e:1cee%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 06:06:00 +0000
Message-ID: <e25446d5-0f16-4ba8-aa14-227f5b91b8a7@amlogic.com>
Date: Wed, 2 Dec 2026 14:05:56 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] amlogic: Update w155s2 firmware to version 6b.10
To: linux-firmware@kernel.org
Cc: bluez-devel@lists.bluez.org
References: <20261110-upgrade_w155s2_bin-v1-1-4533ba6005cd@amlogic.com>
Content-Language: en-US
From: Yang Li <yang.li@amlogic.com>
In-Reply-To: <20261110-upgrade_w155s2_bin-v1-1-4533ba6005cd@amlogic.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TP0P295CA0058.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:3::17) To JH0PR03MB9035.apcprd03.prod.outlook.com
 (2603:1096:990:7c::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: JH0PR03MB9035:EE_|TYZPR03MB7790:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2d48525f-7ccb-46d2-9ea0-2cb469b7919e
request-id: 435c0e50-c529-46db-bcc9-08df503a5677
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|261102123227099003|10067099003|11063799006|56012099006|261028144727099003|261021121427099003|261009223027099003|261022105027099003|261026140227099003|261021123027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	63gsYP6LcAkDGtIDkNaJws1+qauTH7rE4Qox+mz6mIboJsJWOi8vZXAM822PQfHxAf5ERriMACp+gXttxnwu0ft/mbWBcbWZtOmXz6wQL0z6oVvGvOrZ04sF98YAUoOaLEB2zM8H6o8mjUdcimvW054AoUhFNOV4+i3V4OSgXlb5KDcSFt8++iroClQl5uOzsVc/jUybiArU97a++g0C+ZmwqjpAzGcbEbAr2615xsj2g6jh1vNeXrAI0UL6Az6gJkCZhOG0APesA8Oqc/v1zZFzudkOyH/PAFzsBRoYtDP3Uv53GAAAyv5f4/D999/Zv4GNnO3oN0HjO31jzV2IiZ8gmDotH4ZEMTa3TE2DDpwOqjYRhkSsa0hQnf04/NtSiudbGoEE3S5rua7+VwKaotrf/kpWBndqgfGsErMZWTuty6n2xTDrjkFwOyahc2MgtGAI9xGSkjwtN2Ax3MPrYvdvkcnLAE7EeXOc/uQ1FIwKXOdJt1lqCcU+EjOlEeadHY38Y9w0MHzucDU5nZeIgNCzUaMRG/aAMTqBjzREdPL1reDAhrOrKr/hC7DAIwU5P78VkSWeIOg5N+1RFAnGCcguUb+FbBompZYhl2w1149v9YPwiWt7T+gQ6rGgK/Z4GLBwYFS3x0DZyyT/JjX5ZK0Oy9jIJCFpQuPIjhQhuPQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(261102123227099003)(10067099003)(11063799006)(56012099006)(261028144727099003)(261021121427099003)(261009223027099003)(261022105027099003)(261026140227099003)(261021123027099003)(22082099003)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RVFMdXpWcU9ielVpQ2ZyeHphaGV0THRCMzFJTGVyb0FSbjZYVDRlY0hKRGtS?=
 =?utf-8?B?cDZybFVCVzMyYSt3RUpMUDhSbG9NaStrYlY3SzFTTXNpSU02cE5IQTM1eXVQ?=
 =?utf-8?B?SC95UmYrcHorNHdmMk5GRmNpczZWcVBuZGtqN3AwSmVUdDVEQWJ5anR4Mkhx?=
 =?utf-8?B?WHpENElGcEM2Z2EyQWVrdncxdjFickpNSWlSN2JWcTlKN0pocDdya2tVR0RV?=
 =?utf-8?B?aG5DblEvbEFTbWc5eFJFNkhYcHMybngrRWFwQjdFS3BHbm5nT2R4WlBaUE5G?=
 =?utf-8?B?dm1UeUV6MlUyd09rR3ZsNEtiTVE2dXpxNDg1K3pmMjRGcDVrVWhkUFVuZUxW?=
 =?utf-8?B?RlNRdGdydFl1U0F6K0ZRRGpmU0puSHN2a3RPU0ZsbEE3dkVqTVZGcXd4TSts?=
 =?utf-8?B?UUJ1OWxsYWcwQ1VtbHJkZDQ1bVMyVG45bm9iMStXR3VoT3pOUUhzeGp0NnJt?=
 =?utf-8?B?VDMxeVRKcVFNWHFCbDNObTZzS2hUUTMySUlGbGRNeVM5cDdQQ3A4UVNDeDZI?=
 =?utf-8?B?WHprVHprSzVSbWlCQmF6UC9pdHYrUldkSUc2RXlHV0s3QWJ6RTFqSG5Wblpo?=
 =?utf-8?B?bUxZdjh4ZzBybithZ1doZWFONWYwQ1dYTjBZV3p3RFlwTEhaZUJqejBHSG4v?=
 =?utf-8?B?ek9BUm1vdkJucDNpQVdyS29tb1Rray9DWk02MFQ1THppVFVJM05JQXBlVkhr?=
 =?utf-8?B?VGt3Yzh4STI0SSszZ3V2YzNmU2VvOStIcC8rN21KK2M4M0t4YkMzdUFSVXIw?=
 =?utf-8?B?WDcydSs0d2h0ZnVkUE9xT0RZb1lOZ0xRY09FbjlvQWJBVUt4cG5lbW50Rkt4?=
 =?utf-8?B?aXRpUnEvaC9seWp3UnpvMGNZdXQ3Y2p3OUZlaytMdllGaEhzcFlVeDFOeDVR?=
 =?utf-8?B?Tm1VQWF0dWh5NVB6T0cra05qZnFWMENLQUpwL0pHWHZ4RTNKbmdKV1F0T2lP?=
 =?utf-8?B?ZU53QlBRK2FnbnUrelpTdDRoNHNZYXl1bjZHQWRCWUdaQ1lLS3paTklDM1pk?=
 =?utf-8?B?QnBDK0xyWTRjcHBjZU00U0JMV1V2OXpTZzlwWjlEbS9oSzZaNVFTS01zNTZa?=
 =?utf-8?B?dEhHMzg1UTJWeXcwUXFlNTJhb2FlSW5ObTlvSkJXSUkvQTBPL0ptMmcxOStr?=
 =?utf-8?B?ZHcyK01tdzU2U0JOUVVwZ3habDhHcXpwbWRiTkFhWnlkRUNvTmJ0R3dOMFhW?=
 =?utf-8?B?MmtsK3cxRDFtaXN4Wnp0cHJlTnpUenk4S09tSC9DSWpEY1E4TjBFSzFob2tD?=
 =?utf-8?B?TkoyOEtMVXJMdGRWazVVTStMUThvWUF6Qi9nMWRIeWM2T1RrV3F6T0d2dVJI?=
 =?utf-8?B?N2ZiQ3UvQUhHNndqVUZhYlpDekpEeU5vQmFvdlNkWUE5a2Z5Z0VmYzVGSEsv?=
 =?utf-8?B?WndFZ2ZSQi9IdXA2S0FhVDI3akQ0bFNzbDU0MnhIOVFVYVdrdDY0YTlRTk1m?=
 =?utf-8?B?aWFIcnVJSVQ3UjQvU2x5ZENSMGlGa3BMdGZJZmhrNHZuR3FWRkc5eVJzbW9D?=
 =?utf-8?B?ZDlTNE1DbVZRRkFuVzgyb0Z5eFVnMVQrVllwNTVmdnNSN2JKRlVtUU04L3lN?=
 =?utf-8?B?RTBJT3hwRlFXLy9jZXdHMHo1UTJpVUlBT3kwK3RIRXF4ekRaRDI2alN0U2cz?=
 =?utf-8?B?ckRXQWJheVhqZkc4a3c4L1JiUkFLQ3U3NTY3d2FwdTZqMElhdDZBZldIVXlm?=
 =?utf-8?B?WmU5L1VkaXRPbW1hWXBTQzhWMFNFcjN2N1FPTmk3aDI5a3hpL2ZnaGIzbEJm?=
 =?utf-8?B?QVBmcit2b1RpRG5aK0NUaDhtVUdLTkFFejVnMlpFOHdGUzJXalhweGI0QllL?=
 =?utf-8?B?M1RHa2FsQTVIbVVkMUJKYW43T3BDand5cXpFbnpBRkdhL3M0NFVGTGJQaWNl?=
 =?utf-8?B?QnlQcU9XL21WUlVrQmVUcnJuaGl1ZDhSSjREUU1wMTRuNTJaZ1N1NEUzWlpr?=
 =?utf-8?B?VUx5WTJKc1ZWQU5vQm1oNXJsY055cHNXUXJnc3FQdElNUldjU0FwZGFBcDht?=
 =?utf-8?B?UHQ1TmduS1dSRjVuUCtPYVl3cUNMeHBtWWZzcE9RRWVyVGZ1MWtMdUplK1g2?=
 =?utf-8?B?cjhtQTByQndTdW14VzJIQnZLY1JOUzJZN0Q4Z0hTRkxUOTJWeHF6NkRJNC9O?=
 =?utf-8?B?MytKOU5XdUtFaTVuejVsejd3Vll4b1Rta2wrSkllNXVSQWRnL2RYT3ZUTEJH?=
 =?utf-8?B?VWZiVTk5bk5FU3RJTkhtL1Q3TWU3UkVJQWZoeFFKNm81RkR4UGMxdE9WaXZ5?=
 =?utf-8?B?ZkxhY1p2ZFlDSVhubmRYbDlHWXp2S1dkL0lWZ0Z0TVdGOGU0bkJxRnJoKzdx?=
 =?utf-8?B?ZSsybkxPdkV1anJvVGFXbkwrRmI2MHdydHRQamo0QldNWmdiVHUydz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 435c0e50-c529-46db-bcc9-08df503a5677
X-MS-Exchange-CrossTenant-AuthSource: JH0PR03MB9035.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 06:06:00.0570
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xCBtD2laRE33xgGzOUiZNGHljL0Vu1VVD2Udu8LmHTmWUUKFPokUA+teACSHoIQprLZwWaxBBLAc1WJvikgbjw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR03MB7790
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

I would like to follow up on this firmware update patch.

This patch updates the Amlogic W155S2 Bluetooth firmware to version 
6b.10, including fixes for BD_ADDR handling and Secure Connections support.

Could you please review this patch when you have a chance?

If there are any concerns regarding the firmware submission or 
redistribution requirements, please let me know.

Thanks.

Best regards,
Yang


> [ EXTERNAL EMAIL ]
>
> From: Yang Li <yang.li@amlogic.com>
>
> Release notes:
> - Allow cases where BD address is not burned into
>    eFuse (no longer restricted).
> - Mark secure connection as unsupported.
>
> Signed-off-by: Yang Li <yang.li@amlogic.com>
> ---
>   WHENCE                         |   4 ++--
>   amlogic/aml_w155s2_bt_uart.bin | Bin 393224 -> 393224 bytes
>   2 files changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/WHENCE b/WHENCE
> index 27de996d..2101bbae 100644
> --- a/WHENCE
> +++ b/WHENCE
> @@ -10733,8 +10733,8 @@ Originates from https://github.com/nxp-imx/imx-firmware/tree/lf-6.1.22_2.0.0/nxp
>
>   Driver: amlogic - Amlogic SoC Firmware
>   File: amlogic/aml_w155s2_bt_uart.bin
> -Version: 42.23
> -Info: 0x2de8
> +Version: 6b.10
> +Info: 0x6789
>
>   File: amlogic/aml_w265s1_bt_uart.bin
>   Version: 43.13
> diff --git a/amlogic/aml_w155s2_bt_uart.bin b/amlogic/aml_w155s2_bt_uart.bin
> index 02f1fe3f..5ffcd15f 100644
> Binary files a/amlogic/aml_w155s2_bt_uart.bin and b/amlogic/aml_w155s2_bt_uart.bin differ
>
> ---
> base-commit: a42217fc9c813dfc2e0254f0ac21ff6034098a79
> change-id: 20261110-upgrade_w155s2_bin-e2c06ab74cf5
>
> Best regards,
> --
> Yang Li <yang.li@amlogic.com>
>
>
