Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADDE3606A329
	for <linux-firmware@archiver.kernel.org>; Thu, 17 Dec 2026 16:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HpoBDByM
Received: by smtp.kernel.org (Postfix)
	id A9CF61F000DA; Thu, 17 Dec 2026 16:34:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1797525261;
	b=u8rxfB1l6QjMvMG2rWWckZ5KyG6tO8dgsfzcTjO+Q7EQf7Y5vQE1/RDVZGkPJBhlaUJs
	 jeyGFa+p6N0QWy82mrML2lT7OSzXaoVKIHcDchmlYOuQRyj05M6StRWf8lAr5LpP8dT52
	 wXMn/9Ik10hWd3SvUTNa5Vqm+Q2Ad0YLMUkOYN5U8ezR77aTKcidwYFnFa8cRbct53ySz
	 ELjJAMuwkI0xK6XgslJue67RdLF7T8H2tE6wnT7fFirhtT55gWoZe1/606ovI+/o4SBcn
	 mQibKTmRcjPTMTxDc6sinVD6xbeR86crDxTsm2CZtOzJSnZdxAb2q90UiQ2RHAXHoIw==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797525261;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=rXqqF9p2oKcPW4aVB5iU06inn2mKMM6AiE/UJm6NMdI=;
	b=k6nX9toIw2hMS5gBYQRIPeT4ZOTww1tVhkS+GjqKBE4epxSVTj3xN3WRcxTfvF6cu8yw
	 3VrZQ5G76AbaHzyll7aOUc672sJatSCzcxWO8pUdcI2cTPZ7CfOHUheEHDH9EvCBWHHF1
	 oHAtLjPbguvTBZ/PGdzpxHnl4XJxtoPNvIZ7SnBBRqUCPaSmUZxiCR7hZfdRRcy/BFi4K
	 J/tCRMmBoVFSPK2MNbd/xyI3VsXbCXdpRlhaBxVcxaBMyhzhhj8J0zHDg8xV1vN+r+eec
	 WE/JAWVjZVQGWqdxK8qoFLtq8dhSYZoIeXYE7iI08zE33KSFJuRAw7VwJdrGgyCzDGA==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HpoBDByM;
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D0FB31F000D9;
	Thu, 17 Dec 2026 16:34:20 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HpoBDByM
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org D0FB31F000D9
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797525261; x=1829061261;
  h=from:to:cc:subject:date:message-id:
   content-transfer-encoding:mime-version;
  bh=rXqqF9p2oKcPW4aVB5iU06inn2mKMM6AiE/UJm6NMdI=;
  b=HpoBDByMv9VC8lnk21Nx3/7CoPfbDkELxRetqDcuZMGJw33uSFdHLNLc
   Vy0s36miv23UIUTfj7zfKcHveISZMoCnEw3/1POpM2J4N2HennzWXiceO
   yrHgLhjPBA9VyYl24y9T8+LMseyjNqlDQxcaNsXwRlh640fBortd4gSwa
   qXqjrsV6DJr0L4OLZQILi62Ryp/zCKLVgAo54yQDXlvA9ZPrdlWdPxhND
   omN39pPwXkA3ZiCtVFlOaOPRW3IcmQVMx9X8dNDnEC0hEZ8VWug0MEAK0
   sbBZCA2e3DQaGT0M84EHXsqGmUHhTKaMvYQfWMT/uE3JuyUQUXtSfxt3W
   g==;
X-CSE-ConnectionGUID: GIY6d4sYTYeLPRTDkh0xpQ==
X-CSE-MsgGUID: CCUABUXJRHS63n1VaF1u7A==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6667768"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6667768"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 08:34:20 -0800
X-CSE-ConnectionGUID: d9zq4AYITAyVIogVNQBgjA==
X-CSE-MsgGUID: 06dKISiLScSyd9Zd9PXpxw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19450324"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 08:34:19 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 08:34:19 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 08:34:19 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.53)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 08:34:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ojd414XtmB7nlS+or4WFKLBu7FTWN5PFfWcReK9LPjKCFwlf1zQgN1hYh0OycNLcLjH+9AdOFz+IFQpXwZ6dUvWo5q75TQaEwZifzJpkxpRdAYCNnAT8CKzui6ZlTdzMsFIQeysJ7kG2A6JsH0OhsAHzmrX7F8KzkfrGVXYY4DLL8h+AbYBQQiMcSIhgvy8CizhCnM4rTYOr2LRgIHKdZrb3COsnZRiOH9tDWC+psQPi30XrJcUuDTrovFi+hS4OtdJrHXwJA23oT3Py1ueJy24iY/1ywTPJmEGZ8JwBT/zUWXKiPEOg9usRAAfucNtML5cqiKbFKJF8053r3xgmSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rXqqF9p2oKcPW4aVB5iU06inn2mKMM6AiE/UJm6NMdI=;
 b=Us/5lD3C5lOC1bwg5gawX7+o2bD4JJmam4r5pcTzf32elbMCzh/fy/UdxL6QvxeqIg6tgpSBcPsR9wwexzAFBUmyftalLSn+GuIGSzFCwC1tAp39G2nw8vuuE+FUev5pJPs0oJzV7N59LSDJutGgSJhrFolQe7QeDw2jPHRqpsrGVMilTp8itmXYn89QGApT5foPQ9kD0PqrgSzt7s6lj/y8eZoRwHmvfrZkuvS+ZGPygf5OnXkm8pVRzdhJpes70x4AK51ixvP5CPcngcDa9yQ3Bnir30ctHvGQwvVxRFMw+Yqn4Ll/NmWNlyN74Uij57TOxzxayGV8uKMRGd6Uwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PR11MB675443.namprd11.prod.outlook.com (2603:10b6:8:507::5)
 by DS6PR11MB571989.namprd11.prod.outlook.com (2603:10b6:8:49a::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 16:34:15 +0000
Received: from DS4PR11MB675443.namprd11.prod.outlook.com
 ([fe80::11f1:472e:6c1d:5a22]) by DS4PR11MB675443.namprd11.prod.outlook.com
 ([fe80::11f1:472e:6c1d:5a22%3]) with mapi id 15.21.0731.009; Thu, 17 Dec 2026
 16:34:14 +0000
From: "Korenblit, Miriam Rachel" <miriam.rachel.korenblit@intel.com>
To: Josh Boyer <jwboyer@kernel.org>, "linux-firmware@kernel.org"
	<linux-firmware@kernel.org>
CC: "linux-firmware@kernel.org" <linux-firmware@kernel.org>, "Grumbach,
 Emmanuel" <emmanuel.grumbach@intel.com>, "Dreyfuss, Haim"
	<haim.dreyfuss@intel.com>, "Damary, Guy" <guy.damary@intel.com>,
	"kyle@infradead.org" <kyle@infradead.org>, "Hutchings, Ben"
	<ben@decadent.org.uk>, Linux Wireless <linux-wireless@vger.kernel.org>
Subject: iwlwifi firmware update 2026-12-17
Thread-Topic: iwlwifi firmware update 2026-12-17
Thread-Index: Ad2ORHHaqwI2wU/GTwKpGEWRLq0vug==
Date: Thu, 17 Dec 2026 16:34:14 +0000
Message-ID: <DS4PR11MB675443590D4CC845A7A04C3851A35D2@DS4PR11MB675443.namprd11.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PR11MB675443:EE_|DS6PR11MB571989:EE_
x-ms-office365-filtering-correlation-id: 5821be27-2c67-49c2-a9b5-08df5c5b965b
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|56012099006|38070700021|18002099003|261021121427099003|261022105027099003|261022075727099003|261021123027099003|261009223027099003|261022115727099003|261026140227099003|261028144727099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info: ALdJ3dlGHvaQajUm56Sv8intyNGuH6sZjaIMu+phnjGKPV5pg+geadfXMEnfWvN3gCfFPv12LAiW7DdQY3bxpL6VyB1iEMF5l+qpbJZzjxL06blyupSNHpzSX1piP9kqbDbTnH265tJ0eN8F8njaCZJiCExiA2krQpfMSHQiDwQZAoXEl5LS58Rkt3QI+CycWOyr8hCc5ZR3XV2FFP7/R2Ki01LI4GgfdW7GxOhnQlMHuuyWCNbsIt3xsUOgHDASmBfupy71PpNuZjVkHmHIvqFNmH+nt3ANlkXdKKXRmuTnt+MmyEfCTCdUByz9ZGdT3tBVc5/fvxkbVAoSq0ehG/dct2yMm1l9T9g/HnQlNVfTOzBWczOOSYPaA3V/Zvc5r0fAUuQeeRy7ZVqJ7g8muXTyA3iVfcyFUe4Auy4D10iy0kSdk03j6Erg0eXpSyOz8ISqznHiRKk1/kz2C7Z4eAnuRF7MMGo1jYqs1HuCFoi0t68OezI2BZvKg5knede//DlA3T5ix7X6+p2TKLvr2OH6BDTdcTpCj6GKc62b1eJ79UQVWSa5x3WitiPqRMwK4RFhfkhTUfKC2+oOcCIGWCiEcMREReXGmA4+rM7WyIgOBU+vZtv4EHvTKv0CAJSuMsLD7Vb283mbSEZUahtJpZmFhu9rbnG2P2cqdOUuXrvlGVMOQk1NbY8ROgHAFInj
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR11MB675443.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(56012099006)(38070700021)(18002099003)(261021121427099003)(261022105027099003)(261022075727099003)(261021123027099003)(261009223027099003)(261022115727099003)(261026140227099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cHpPbzcrVG9scVUwR0FDbVhEVkQ5WkNLMWxYSmRnM0tldTkwbGgyanJBeHZV?=
 =?utf-8?B?SmN3cUh2L0RQdC9GWk8vY0MwdGxKTjRkUUpkR0tqRmlzOWlFUkRFd2lOdHBv?=
 =?utf-8?B?UjFoUjd6NE1aS3RwQVJvY2U5ZEdmOWgzT1NiU2dMNnUwclE1aDU0K3cyL0kx?=
 =?utf-8?B?Wkp1YnF5WjJuRDlmVjFnTk05ai8xTkVaL3U4V2xMbVRIRjlPK2ttRVBaaGxC?=
 =?utf-8?B?dzBhMU4wSHl1aHlTMjArOXNrZEJFeC9rMHM3UUJSU2szVHFBSnhHQ1Z0Szhn?=
 =?utf-8?B?VkJ2cXh3dVl3YTc0ZDVGZyt0OXJieG4wSzhSbnB4d1lqL1k1eXBYWFIvWGJj?=
 =?utf-8?B?TGVJZFZXRytuK0V0TE4rSzhtbTQ4STcvYm1aR20xWWRsUnpSOGwvdlRWdldR?=
 =?utf-8?B?a1F2bitLemhvZ1d4cG9GeG1kZTRYbG45T0d1eHM1aDZyNHBnSU40MS80R2xI?=
 =?utf-8?B?c05FcUUyMlRYRGpIN0hHdk9XMFZ3Y0UrMU5kZ3pPbUZLK0ZMK1hoSFh3M2xO?=
 =?utf-8?B?WkJzUSthK0V0dGxzbHFFNk9kZ1RMcGdmQUxITDJrakJYMjA3NC9xenYyR1ZQ?=
 =?utf-8?B?amp6MzEvRk9FcmxuNDZVRi8xQXVITFV0eGptblZRV1BGWmliMEd3UUt2aWI4?=
 =?utf-8?B?VHV6MTh4RE53aGQ2RklWdE1Ca2xiaHNFZW9HeDBJU2dnZzNuTUNBOFdlZUxS?=
 =?utf-8?B?TitpZ2xSdTF4dHNQdHZwSWIyYlVkdjIyd2hKVGhSanUrVVM0MTZNb3ZDV1dX?=
 =?utf-8?B?RG5OZVVldnkrU1ZjdlZkRi9lMGQ0UGRhZngycXBhYVBwTy9wOWJuR21xNWk0?=
 =?utf-8?B?enBzeFJ4QlB1TzBMc1c2dHlkaGxCWHVlY0NNN29QZnpyZ0ZhL1cwMit6aTcx?=
 =?utf-8?B?bGhEVm9LNlh5UEZ2RE04WmZ1UW1oR0Z5a2w5WldJVkJvc0VzanRDNjdSNW1S?=
 =?utf-8?B?TGRDN0c1L2t5L01VYUhJbUhNdHJwNDcwWXlwUU5adGVUUms5NWlkbUtMdlNl?=
 =?utf-8?B?TUhJbHdNMEhFbWNHNUZZOVhPcU1zUVprQzhUZW1YQUo1UkIxc3BMTVJaVzV4?=
 =?utf-8?B?UU14bjN1OENKb2pHMmNmeVZteWY5QjZldWtrWU9aeXcxOGFkV3RITmlNTkJI?=
 =?utf-8?B?bnRoV01lOFM5Rjl0WjNseWVSTVRxSjRZRTBlK0pSdXNMNE1XSTRWZ0JITlls?=
 =?utf-8?B?Y2taQ2ZZZUlvcy8wY0VQU3lQOXpqV0xrUkZ3MlhLRUh3MHpTL2dLYkRob2J5?=
 =?utf-8?B?WFYzM2tmditRSkRabjJ6WXR4cnlINGtPTGxycWtyYTJVV3QrZkJaZXc0QkxL?=
 =?utf-8?B?aVNyVmxLajRYOFV1NU5kWmFwNmsxaStSd00yZWI0czNMd09OUnU2ZWUzNlJu?=
 =?utf-8?B?QVBVYmdjVVdoQ1hWUE90ZFBvWG9HR055T0lRM3VMRlJaR3M3SHJHNWc5U3Vx?=
 =?utf-8?B?Ui90RjgxUkMxRFR0QTlxUytXcG1qMUtmYzV6K0E2QmtMQkpueVdzOGdGRFVh?=
 =?utf-8?B?ZHJYVVV0VXY3WmVsdFVLd1J2UjdRd0NpR2Q3MjBwRytzWUxTcjUrbDNtbldV?=
 =?utf-8?B?R1Jpend4U2Y4VndBbk9WbGl1RHNLS01vSlNaWHBXK2pJbVFxZ2s5UXFJa2Fo?=
 =?utf-8?B?VE9obHJNU2lxdkZZUkk0RUNPdHlDWThqeERTbDVJc1k3dmtJQ2FtUXFyb3Bh?=
 =?utf-8?B?R3NkbDVRSC9mdG5EYkF5cVdEdjJsbXRTSTgxUHlvKzE5eE9Hbi9xTHQwZzNp?=
 =?utf-8?B?YjlUY0lFeE4vcDRiN1pvTFFZMUdYR0ZQRE9udWJibDlPdHNCVUhwblJOSjRu?=
 =?utf-8?B?ZTN4c3dxS3FabFkzMmo0NmZ2MUR6dHBNV2hPa2U1V1lSSWRHc1VMMVlFNDh5?=
 =?utf-8?B?ZWRuZU9lR2JHWDJSdGs2WWc2K3ZIZUs2c2I4MExITXBBMTVUYUpvTG4yQVV5?=
 =?utf-8?B?SFM3N082blBialpKUnY4bFRtUi9CZ3RRd2RKYjBHYU0zbWhkV29Qd2JsV05o?=
 =?utf-8?B?T3RRWTZyS2g4L3JFMEJIVS9idmR1STRCYXZGdURSN1o3eFJQNk5lakhpU2dh?=
 =?utf-8?B?TXJxSENKQjN3VWdad3p5TlhCNzRPa1lPSTJvYTZDR2RaNGxhdUN5Tk4vNE1l?=
 =?utf-8?B?YzVidnZIMjliSUVRZk5Od2VvbE9RRkFjTjhaNWtMTGloWnpqNVMvbFZRZTJH?=
 =?utf-8?B?NlkwcjJVbEVGRnN5Y0JPa2ZRWEo0dmFjczRvc2dqNVNVNHc4RnB3L0llL016?=
 =?utf-8?B?RVJUTlQrdktYZUNXRHVKaHlmZnd3YmEvZDdXTC9ncUFGVkFncTg1TUFrRktG?=
 =?utf-8?B?d1FzOUtEMkJxRFRSM0ZPbVA4YjRFREdxazRuWE93L3R4NWdsQWx0TFp2NXpW?=
 =?utf-8?Q?FavBh8BQkNIM8EYA=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: jFb4m8Hfx5bzzDf7b0d+l2qyBMObF4o5supLkFAhX5MQ1bJ8S2sx0WwJkItL3DQqp9zrp0j0/N4J6DPEncIS6Ds9ZXRqrIMnEkbAEJjV1W9TD58CydI7dclGm3b3jxfUgSlobzosILM1mg4MF0pnFlmpxvylfLxcT7dsO6ZQj1Lvxv5VR66qtkxahQrFU+6ZlPHYWQyIo8OHNbnzY+a0DTmyuT7+/xTEt0CiLTHF4Ca3d7QucOMTKnQ5+A2o3gUKVnuuSTg1iOaOGkvAQnsYdQify0VjopSicUlpn+cLuHH8ytND1s99IEMje6DHIJ9eyi0NxQQztXAsro4Y6KKGhQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB675443.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5821be27-2c67-49c2-a9b5-08df5c5b965b
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 16:34:14.3648
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: iihEDWsMzxd5ctvNcDo81Ag6kan9aRIhcifShJkkph5LaJxLK07K1J2eOD74QfKQ73FtpfL7OoV3cCacciJyfb8WVyQgDefYkjY8hGD2vbgCFLye1FQk8If9Tw+y3SGS
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB571989
X-OriginatorOrg: intel.com
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIGZvbGxvd2luZyBjaGFuZ2VzIHNpbmNlIGNvbW1pdCAxZGJkMTg4YzlmZTczZjE3ZmI1NjY2
YjBiY2RmZGRkNDEzNzk2ODZkOg0KDQogIE1lcmdlIGJyYW5jaCAnYW1sb2dpYy1zNC12ZGVjJyBp
bnRvICdtYWluJyAoMjAyNi0xMi0xNyAwMjozMjoxNyArMDAwMCkNCg0KYXJlIGF2YWlsYWJsZSBp
biB0aGUgR2l0IHJlcG9zaXRvcnkgYXQ6DQoNCiAgaHR0cDovL2dpdC5rZXJuZWwub3JnL3B1Yi9z
Y20vbGludXgva2VybmVsL2dpdC9pd2x3aWZpL2xpbnV4LWZpcm13YXJlLmdpdCB0YWdzL2l3bHdp
ZmktZnctMjAyNi0xMi0xNw0KDQpmb3IgeW91IHRvIGZldGNoIGNoYW5nZXMgdXAgdG8gNWY4ZjA3
MTkxMTEyNWI1Yzk5ZDJkNTViYWZiYWE1ZTM1YTQ2Yjc1NDoNCg0KICBpd2x3aWZpOiBhZGQgQnov
U2MgRlcgZm9yIGNvcmUyNC4xMDAtMzIgcmVsZWFzZSAoMjAyNi0xMi0xNyAxODoyODowOSArMDIw
MCkNCg0KLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLQ0KaXdsd2lmaS1maXJtd2FyZTogUmVsZWFzZSBjb3JlIDI0LjEwMA0KDQpS
ZWxhc2UgY29yZTI0LjEwMCBhbmQgdXBkYXRlIHNvbWUgb2YgdGhlIDI0LjkwIGltYWdlcw0KDQot
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tDQpNaXJpIEtvcmVuYmxpdCAoNCk6DQogICAgICBpd2x3aWZpOiBhZGQgQnovU2MgRlcg
Zm9yIGNvcmUyNC45MC00NTcxMyByZWxlYXNlDQogICAgICBpd2x3aWZpOiB1cGRhdGUgdHkvU28v
TWEgZmlybXdhcmVzIGZvciBjb3JlMjQuMTAwLTMyIHJlbGVhc2UNCiAgICAgIGl3bHdpZmk6IEFk
ZCBIci9HZiBmaXJtd2FyZSBmb3IgY29yZTI0LjEwMC0zMiByZWxlYXNlDQogICAgICBpd2x3aWZp
OiBhZGQgQnovU2MgRlcgZm9yIGNvcmUyNC4xMDAtMzIgcmVsZWFzZQ0KDQogV0hFTkNFICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHwgIDQ2ICsrKysrKysrKysrKysrKysr
Ky0tLS0tLS0tDQogaW50ZWwvaXdsd2lmaS9pd2x3aWZpLWJ6LWIwLWdmLWEwLTEwMC51Y29kZSAg
IHwgQmluIDE4Mzc1NjAgLT4gMTgzNzY2MCBieXRlcw0KIGludGVsL2l3bHdpZmkvaXdsd2lmaS1i
ei1iMC1oci1iMC0xMDAudWNvZGUgICB8IEJpbiAxNTg0NzY4IC0+IDE1ODQ3NjggYnl0ZXMNCiBp
bnRlbC9pd2x3aWZpL2l3bHdpZmktYnotYjAtd2gtYjAtYzEwOS51Y29kZSAgfCBCaW4gMjA0MjI4
NCAtPiAyMDQyMjg0IGJ5dGVzDQogaW50ZWwvaXdsd2lmaS9pd2x3aWZpLWJ6LWIwLXdoLWIwLWMx
MTAudWNvZGUgIHwgQmluIDAgLT4gMjA0MTkzNiBieXRlcw0KIGludGVsL2l3bHdpZmkvaXdsd2lm
aS1nbC1jMC1mbS1jMC1jMTA5LnVjb2RlICB8IEJpbiAyMDc5OTEyIC0+IDIwNzk5MTIgYnl0ZXMN
CiBpbnRlbC9pd2x3aWZpL2l3bHdpZmktZ2wtYzAtZm0tYzAtYzExMC51Y29kZSAgfCBCaW4gMCAt
PiAyMDgzNzEyIGJ5dGVzDQogaW50ZWwvaXdsd2lmaS9pd2x3aWZpLW1hLWIwLWdmLWEwLTg5LnVj
b2RlICAgIHwgQmluIDE3NTMwNjggLT4gMTc1MzA3NiBieXRlcw0KIGludGVsL2l3bHdpZmkvaXds
d2lmaS1tYS1iMC1nZi1hMC5wbnZtICAgICAgICB8IEJpbiA1NTA3MiAtPiA1NTEyOCBieXRlcw0K
IGludGVsL2l3bHdpZmkvaXdsd2lmaS1tYS1iMC1nZjQtYTAtODkudWNvZGUgICB8IEJpbiAxNjA1
MDE2IC0+IDE2MDUxMTYgYnl0ZXMNCiBpbnRlbC9pd2x3aWZpL2l3bHdpZmktbWEtYjAtZ2Y0LWEw
LnBudm0gICAgICAgfCBCaW4gMjc4MjAgLT4gMjc4MjAgYnl0ZXMNCiBpbnRlbC9pd2x3aWZpL2l3
bHdpZmktbWEtYjAtaHItYjAtODkudWNvZGUgICAgfCBCaW4gMTUzOTgzNiAtPiAxNTM5ODM2IGJ5
dGVzDQogaW50ZWwvaXdsd2lmaS9pd2x3aWZpLXNjLWEwLWZtLWMwLWMxMTAudWNvZGUgIHwgQmlu
IDAgLT4gMjIzMzQ3MiBieXRlcw0KIGludGVsL2l3bHdpZmkvaXdsd2lmaS1zYy1hMC1nZi1hMC0x
MDAudWNvZGUgICB8IEJpbiAxODExNDg0IC0+IDE4MTE1ODQgYnl0ZXMNCiBpbnRlbC9pd2x3aWZp
L2l3bHdpZmktc2MtYTAtd2gtYjAtYzEwOS51Y29kZSAgfCBCaW4gMjE0MDc4NCAtPiAyMTQwNzg0
IGJ5dGVzDQogaW50ZWwvaXdsd2lmaS9pd2x3aWZpLXNjLWEwLXdoLWIwLWMxMTAudWNvZGUgIHwg
QmluIDAgLT4gMjEzMTcxMiBieXRlcw0KIGludGVsL2l3bHdpZmkvaXdsd2lmaS1zYzItYTAtd2gt
YjAtYzExMC51Y29kZSB8IEJpbiAwIC0+IDIyNjk1OTIgYnl0ZXMNCiBpbnRlbC9pd2x3aWZpL2l3
bHdpZmktc28tYTAtZ2YtYTAtODkudWNvZGUgICAgfCBCaW4gMTczNzEwNCAtPiAxNzM3MTEyIGJ5
dGVzDQogaW50ZWwvaXdsd2lmaS9pd2x3aWZpLXNvLWEwLWdmLWEwLnBudm0gICAgICAgIHwgQmlu
IDU1MTUyIC0+IDU1MjA4IGJ5dGVzDQogaW50ZWwvaXdsd2lmaS9pd2x3aWZpLXNvLWEwLWdmNC1h
MC04OS51Y29kZSAgIHwgQmluIDE1OTE5ODQgLT4gMTU5MjA4NCBieXRlcw0KIGludGVsL2l3bHdp
ZmkvaXdsd2lmaS1zby1hMC1nZjQtYTAucG52bSAgICAgICB8IEJpbiAyNzg2MCAtPiAyNzg2MCBi
eXRlcw0KIGludGVsL2l3bHdpZmkvaXdsd2lmaS1zby1hMC1oci1iMC04OS51Y29kZSAgICB8IEJp
biAxNTI3MDA0IC0+IDE1MjcwMDQgYnl0ZXMNCiBpbnRlbC9pd2x3aWZpL2l3bHdpZmktdHktYTAt
Z2YtYTAtODkudWNvZGUgICAgfCBCaW4gMTY3OTA4MCAtPiAxNjc5MTgwIGJ5dGVzDQogaW50ZWwv
aXdsd2lmaS9pd2x3aWZpLXR5LWEwLWdmLWEwLnBudm0gICAgICAgIHwgQmluIDU1MDIwIC0+IDU1
MDIwIGJ5dGVzDQogMjQgZmlsZXMgY2hhbmdlZCwgMzMgaW5zZXJ0aW9ucygrKSwgMTMgZGVsZXRp
b25zKC0pDQogY3JlYXRlIG1vZGUgMTAwNjQ0IGludGVsL2l3bHdpZmkvaXdsd2lmaS1iei1iMC13
aC1iMC1jMTEwLnVjb2RlDQogY3JlYXRlIG1vZGUgMTAwNjQ0IGludGVsL2l3bHdpZmkvaXdsd2lm
aS1nbC1jMC1mbS1jMC1jMTEwLnVjb2RlDQogY3JlYXRlIG1vZGUgMTAwNjQ0IGludGVsL2l3bHdp
ZmkvaXdsd2lmaS1zYy1hMC1mbS1jMC1jMTEwLnVjb2RlDQogY3JlYXRlIG1vZGUgMTAwNjQ0IGlu
dGVsL2l3bHdpZmkvaXdsd2lmaS1zYy1hMC13aC1iMC1jMTEwLnVjb2RlDQogY3JlYXRlIG1vZGUg
MTAwNjQ0IGludGVsL2l3bHdpZmkvaXdsd2lmaS1zYzItYTAtd2gtYjAtYzExMC51Y29kZQ0K
