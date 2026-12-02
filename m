Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81193606A31A
	for <linux-firmware@archiver.kernel.org>; Wed,  2 Dec 2026 01:06:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=commufa.jp header.i=@commufa.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=fr0Quj0S
Received: by smtp.kernel.org (Postfix)
	id 7CA0A1F000C1; Wed,  2 Dec 2026 01:06:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=106.153.250.44
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796173601;
	b=fq7cwwBDwQ2t49FhNr9R8dOhEeE3u3G+cU9JCryQR/d/RmRlfNLPBh8UAL3BvygNg/eu
	 q+1viYPfKOlKOhqx0ScO4N3s+lgFqMM0z4/bcNzKmas0Ak9OcSysDqykV+2EHEJpUL/aN
	 sgEerndeELIL8p0WponLVLt3JwaAPXILHsT6le/E3sdeP2Sedg0WNae8v4U5Wwat1mogh
	 hoAR9bFT2gsqPzu12Kj3P4+C0GnTZE1EG9yt7Gxg0x17hCUx+lnAg9PW6qiJoIgbxUhxl
	 e2oYFAO56RSVxNWIuw6PCodQmSDG8tTGSAK3kqsQLoFL4fD7QKAbzYGh006YEeg6aGg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796173601;
	h=DMARC-Filter:Received:Received:From:Subject:To:Content-Type:
	 Content-Transfer-Encoding:Reply-To:Date:Message-Id:
	 X-Authentication-Info:DKIM-Signature;
	bh=VtjfVo8eHOQ7Z1REVO/sP6cb6Gw/s6FpQBnbMZFv3PI=;
	b=QYrsp4B7aNpZdbaHYOL9JoX8DYhF6uHJRxlPIno1bDrjHoB6/SO6vPS+O9vM8eRHYd7W
	 YsyFpr0ahMUxhW8RNSoTQHVCbntAt0ZGLpT5qWq1bvCaaWt7n3L4X5FgS86xg4I033jta
	 oO82Tt2e6+VCcGZkRxUGFHuF5gfAiwOQcrM8eqvDGiFTaArUVj106ZViQIVpt0n2gpgNJ
	 wpv7hyqQI0i3trfLlQUnMPwXQlECCjE5Y6+L2K8pLvr8YhLle7B4WaYQr9A5pvfzD519v
	 AcXIO0gOADo9aDQQm9Bw/mhreAQZ1zaMaSlve/g3bTEGGIhOIWP1gKogSea1cMCxbag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=commufa.jp header.i=@commufa.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=fr0Quj0S;
	dmarc=fail header.from=commufa.jp;
	spf=fail smtp.mailfrom=commufa.jp;
	arc=none smtp.remote-ip=106.153.250.44
Received: from mta-sp-w02.commufa.jp (mta-sp-w02.commufa.jp [106.153.250.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 920281F00893
	for <linux-firmware@kernel.org>; Wed,  2 Dec 2026 01:06:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=commufa.jp header.i=@commufa.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=fr0Quj0S
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 920281F00893
Authentication-Results: smtp.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=commufa.jp
Authentication-Results: smtp.kernel.org; spf=fail smtp.mailfrom=commufa.jp
Received: from mta-snd-w02.commufa.jp by mta-sp-w02.commufa.jp with ESMTP
          id <20261202010631526.IGJS.94891.mta-snd-w02.commufa.jp@commufa.jp>
          for <linux-firmware@kernel.org>; Wed, 2 Dec 2026 10:06:31 +0900
Received: from WIN-ATSA8FLM3DD by mta-snd-w02.commufa.jp with ESMTP
          id <20261202010631179.NXHS.77353.WIN-ATSA8FLM3DD@commufa.jp>
          for <linux-firmware@kernel.org>; Wed, 2 Dec 2026 10:06:31 +0900
From: "Arabian Investment Group" <info@commufa.jp>
Subject: Re: Quick Question
To: <linux-firmware@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
Reply-To: <mr.georgeharry@arabiainvestmentsgroup.com>
Date: Wed, 2 Dec 2026 01:06:31 +0000
Message-Id: <02302026120601CE4427BC44$402433D920@commufa.jp>
X-Authentication-Info: rtiz76wo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=commufa.jp; s=default-1th84yt82rvi; t=1796173591;
 bh=VtjfVo8eHOQ7Z1REVO/sP6cb6Gw/s6FpQBnbMZFv3PI=;
 h=From:Subject:To:Reply-To:Date;
 b=fr0Quj0SNw54FKn5BEr2q4bNOScs1Sdx4vhm+pEQ2tBrhPfAbEuua7lvpVB3SIOBAMMt253e
 FBB6f/fCuITWNJRODBoEEFI8fnchZQylgmxqu5zusJ8GxRfo5YSYrG74LYYWdSPV4bIxJ/dedA
 4SlQZC7qB5l/j/KVuGnArhnIaeCkjTxqp9herQxxpCabrPi1MCHJ8Ji201l6BfX/Hoh8MwwCIs
 28fQsh6Kwk+Lw5SpPZe5aT7zXnu6dnuRUp7n1jfjVh4ymvQAxSIbOz/lcGp5NcDGFXTkRPkkcx
 bByTVawFCyqZERgzhm4vjV/25NGpUkZI5p2tt0814ycl80Ng==
X-Spam-Status: No, score=0.7 required=3.0 tests=BAYES_50,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,SPF_FAIL,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Warm greetings

Are you interested in financing for your project? Our investors are 
prepared to invest huge amounts at an interest rate of 2.5%.

The entire process is handled smoothly and transparently, in strict 
compliance with applicable laws and regulations.

I look forward to hearing from you if you are interested.

Sincerely,

George Harry 


