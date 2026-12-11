Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3DC7606A31A
	for <linux-firmware@archiver.kernel.org>; Fri, 11 Dec 2026 02:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Yl3ICz6b
Received: by smtp.kernel.org (Postfix)
	id D51401F00A04; Fri, 11 Dec 2026 02:11:54 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796955114;
	b=xBPLgmtqExrYU0YtA7M2/KrauX9L2ycfMqCABdTxzwla3zhikzOi2slGbEx1cUhRmdNZ
	 OUEWo0kNdauPgeugg58ByZkyAPkdgd91ke6K12tOh59CCdTphpmFoFRZI3rYWKiTu+m1G
	 z/wOVFP/mZmCao1ShntSlBSLM6oCeOD4krG9PqC7zJt0wbB86OOsnbm2/MBWrzzEpAmH8
	 GsiSRytlg/Y3eWzNCC05ZUKcizNDSQz7EzG3lNqQWRoWAv4XqENqPR34/PDciInfpqNIB
	 MQ1EWCGx8OjgPz8MvSGhSIZZK6FCjLhdnJ7Vo5GQQWb8CwzePtS84qLTHAf2nDcQSZQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796955114;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=SCqoB5veQ4cxA44F7ampgcw9O2Rn7IEUwyjP5UxdVrc=;
	b=smXHWZX34Hh+84626hbRrx/pxD4fBCR4ySSYXD+Y+TdZ7lMnLYgvFoq+xuSakAWljibQ
	 ZW+zkFrHeM+K5A0wkkPVVJY0AhfQyIaxm7Y7FiTx6ktTt/um5YRiEnLBOXFwRvVrITenb
	 lzgk9xOiy5U8bNCFkuuG3KfKzy+/BDsn8ZLuDySFQgsmEYMq6I0SZtJYW8rCHkm8WpXJz
	 3z/R6HaOIdfLn1+e3Vc2IdQkamCz3DI2ssMZJFbqcFD/nMKw6u/ad7K5wAMN8vuQlzV/Q
	 qDnxay3OM50fB17d+ekD9c7V6NK4BGJdYBoaiEHw1CKnlpuoxBzQf9fTGMces7X8XkA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Yl3ICz6b;
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.kernel.org (Postfix) with ESMTP id 6531E1F0093B
	for <linux-firmware@kernel.org>; Fri, 11 Dec 2026 02:11:52 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Yl3ICz6b
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 6531E1F0093B
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=SCqoB5veQ4cxA44F7ampg
	cw9O2Rn7IEUwyjP5UxdVrc=; b=Yl3ICz6bz2RrpaGAxHh8LWLxiaGPgzR7IRTIB
	IwsDSsaWMXCXAXT9E8gLYGI9NmzzNXuh0eKf6+J8arG9m9CtHKdAms1ZguB9zb1K
	sHrnF86QOIfnfmGRhRQup2+euVxcbwQNfU0sbBmYoCbeq5HkopI0x4wmKxo8oQmu
	WGP6eQ=
Received: from [127.0.1.1] (unknown [114.214.195.61])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgBX4kbmWxtrLxJPAQ--.4582S2;
	Fri, 11 Dec 2026 10:11:50 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-firmware@kernel.org,
 Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org
Subject:
 Re: [PATCH] qcom: add audioreach tplg for Lenovo Legion Y700 Gen4 (TB322FC)
Date: Fri, 11 Dec 2026 10:11:50 +0800
Message-ID: <179695511008.1882012.11441597054162834060@mail.ustc.edu.cn>
In-Reply-To: <ati2wpebhaxwo3p3a7gwmhyflj62oblhalcqc3wtqr5unq3vru@m5ydtynk7ihh>
References: <20261209015542.2776979-1-xiaqinghuan@mail.ustc.edu.cn>
 <ati2wpebhaxwo3p3a7gwmhyflj62oblhalcqc3wtqr5unq3vru@m5ydtynk7ihh>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID:3pYKCgBX4kbmWxtrLxJPAQ--.4582S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYj7k0a2IF6FyUM7kC6x804xWl14x267AK
	xVWUJVW8JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26w1j
	6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK6I8E87Iv67AKxV
	WxJr0_GcWl84ACjcxK6I8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvE
	ncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I
	8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2xSY4AK
	67AK6r4UMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrV
	AFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCI
	c40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267
	AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_
	Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8S38U
	UUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARERB2sbNiQAUgAzsF
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Please submit the pull request to the audioreach-topology itself

The PR adds sm8750/SM8750-Lenovo-Y700-Gen4.m4 and its TPLGS entry in
CMakeLists.txt; that m4 source produced the binary in the patch (18236 bytes,
sha256 c6fffdbc86fbc063d609ecbd8adddc232d07d246cbc00d15cfb466166b73eb42).
This linux-firmware patch is withdrawn and will not be resent.

This reply was drafted with an AI assistant; the size and hash above are from
the patch I sent.

