Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CFBF606A685
	for <linux-firmware@archiver.kernel.org>; Thu, 31 Dec 2026 22:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=isVbmgrS
Received: by smtp.kernel.org (Postfix)
	id 474D71F000D0; Thu, 31 Dec 2026 22:40:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=95.215.58.150
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798756803;
	b=Lc1RPr3MmSmZrIkNGXy72w2lxJ0HglHT5AxMWCoUVODrM4ASe3g39+WrHSuPaqsifUqZ
	 K7qzF5KC56T362KF20fMig6rs1zGzKaHIXpjdGO1/fcf7a2o5WOiEkhTJnnTqLsw4LHeN
	 LJTpAHgV95X6Tf1o5sDzmD0lO4H1NqqWEORTajaOL+QVfRtMZoiyUWkGwPVlQqMoZJ5wf
	 i8A3tQAeXhNab3NeY6r9AlBzJUM2uQcd/p5Av/XI9kzzYOd9+LLGHcbcmYrxCNhmMhDwA
	 fuuUNFQaYu5JDx1eTFztnuK9/Lu1EHJaxYKIZtJN/Y7sQwyo37U3NWLXaIsCTOsL5OA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798756803;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bEQfGhgNRynNxYVtkbdiPhkfWCIIw+0iVXkc+nUGtg8=;
	b=2rot5rIkuBlCcWOSSlqnMsvDwXH1w8seUrtv/IRZ9gq9z9v79OplZNbv0wGbcCnOZxjR
	 /NMWQYaP19OIGyCjvuQiVuYEQymkPl2v+QIsqYerT9IlbYmt5b+PaOzec9nWriz4rp1BT
	 CWLIgQJC4iBdDY0QTZO/HZOIpD+yGZaGjjDrze04sH4XKQT6elAbE9jyk7Kr4hsU8HbuS
	 YRdCrCWORqXpVPlKNSbjqPjmrAnUAhUagbOa3pBYHMhYi6COhy1r0Cc/xt0u9XQ87FUQg
	 GNLjmVV6t39Dp6ZJamiylTy7S0v1tds9PweQEw0zgxsu0/kynKrVLrXqn2gCK6eittg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dmarc=pass header.from=justthetip.ca;
	spf=pass smtp.mailfrom=justthetip.ca;
	dkim=pass header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=isVbmgrS;
	arc=none smtp.remote-ip=95.215.58.150
Received: from out-150.mta1.migadu.com (out-150.mta1.migadu.com [95.215.58.150])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E99B81F000C4
	for <linux-firmware@kernel.org>; Thu, 31 Dec 2026 22:40:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org E99B81F000C4
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=justthetip.ca
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=justthetip.ca
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=isVbmgrS
X-Envelope-To: linux-firmware@kernel.org
DKIM-Signature: a=rsa-sha256; bh=jdKjpbZkTxq97SdUvJqoT+agdPfz9PmK3W9xuPl7ECA=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798756800; v=1; x=1799361600;
 b=isVbmgrSaL2jJMqifeqC/ICOtmgl4jBTOtWwBr7np9BPZ2dktSpEifr18VySusV2tLPqATSL
 /bCl3emetuPp0eDD4PQJgOEL7N4WkPaClzxEcN8+Q8HKZfMzkBu47LzvhMZElDJW0F5Cn34nG/e
 8GVWsGb/AlM6vlcGoeq0LV3gX0WuUvC9mJTi5I3CKBnNrvUT8ZqGtnab2ThewMDO7P96QOoHgcU
 ibyOR6pCeMT/HRW0jxk4/+Bs8PI7W607hGr1ew3Ws5mPNW49DFNh25wRka/Atlo5afCHQeqIYZX
 7JSfp9Udtly+iaE8Ft3vhcuRWAeXlXX/lf5Kpw9TvnicQ==
X-Envelope-To: linux-firmware@kernel.org
Received: by smtp.migadu.com with ESMTPS id 65ddea2c024b3fe8;
	Thu, 31 Dec 2026 22:39:59 +0000
X-Mizu-Trace-ID: 65ddea2c024b3fe8
X-Migadu-Flow: FLOW_OUT
From: Devin Wittmayer <lucid_duck@justthetip.ca>
To: patrik.hrzic.sk@gmail.com
Cc: linux-wireless@vger.kernel.org,
	linux-firmware@kernel.org
Subject: Re: [REGRESSION] mt7925e: Wi-Fi throughput collapses to ~20 Mbps with linux-firmware 20261224 (MT7925 build 20261126113102), fine with 20261124
Date: Thu, 31 Dec 2026 15:39:51 -0700
Message-ID: <20261231223951.34919-1-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAGJg5VckVQLYL36770Vf1ZT_NnP_pJ2Hy6c0UEfGAvgYaG3r7Q@mail.gmail.com>
References: <CAGJg5VckVQLYL36770Vf1ZT_NnP_pJ2Hy6c0UEfGAvgYaG3r7Q@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 31 Dec 2026, Patrik Hržič wrote:
> i.e. firmware is the variable; kernel is not (fast on both kernels
> with the old firmware, slow on both with the new one).

Hi Patrik,

Thanks for the detailed report. This looks a lot like a problem I sent a
driver fix for last night:

https://lore.kernel.org/linux-wireless/20261230221158.76251-1-lucid_duck@justthetip.ca/

I saw the same slowdown with this firmware on one of my routers, and the
fix brought the speed back. Someone else with a slow MT7925 reported today
that it fixed theirs too.

To see if yours is the same, run this while connected (any firmware is
fine, and use your own interface name):

  iw dev wlan0 station dump | grep MFP

If it says "no", the patch is worth a try. It applies to both of your
kernels. If it says "yes", it's a different problem and this won't help.

Devin
