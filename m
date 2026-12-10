Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=106.153.227.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891121;
	b=RtXdysg6wCf9RKA2AHIj4STgzwDziz70JxlGKalpC+Gun91oDlnowrjnjhpsurUklYcQ
	 pxcxoBgl5BSfGwg+ek3szDNH7nO4n0/VxkRyjcTn1iWSVRJxiw7vp1p3irKDNVXZBI+3g
	 K9QJorvS2sQejLmcdvTJbEqFAlCW3HozKZ/6TnWsCJYluedT5Vv6Jh32P7nfMxAczBMrI
	 cGgocVk402PzFviRnvnYqBDWYMsG1IfzLFDmBQC7ws0wbGrMW/e6e/ZD+K8rGJMrnMUPU
	 YYGyhBO+PImdKMrVlN/wmG7PwgMQacAbm3YPIGs+5c1GS7BraCWi/ntlT1gUDQVueBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891121;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:DKIM-Signature;
	bh=zvTFtobWAVwoXu6r5Pg+kLhpL54btxm2Q9svOwuk+pE=;
	b=RPfF252FHs478tSNPaf0UfzrwwriulicQWHbVolyAbcgjJtjvjhxWv/Rgb8oEhKBIye6
	 +ZADYDX8uY3rkKImLwBROKx2OOm0ygf6BZ/l/0MlaP1btbY5Wyld+kWb03G7Zo2wt+am1
	 rNoQwLP3vvQ3VgGrn/1a4GFpf5muJcd0WwfAqTd0iDGzs9FcQqTloezc0wURcbIAJKzrL
	 GvqkDcXA3aFqvklEu3v6MhmsMH3Sbsz942pGncirHLMH/1kT6aWyICmUv6ixRiq3KiXWZ
	 MgF7EcC79Bpee/3JyPIStlcxIeDSdqljrwvL/zpNAgI87TZEZH8wM6U/aCuQB9njUrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nifty.com;
	spf=pass smtp.mailfrom=nifty.com;
	dkim=pass header.d=nifty.com header.i=@nifty.com header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=WRL8Qals;
	arc=none smtp.remote-ip=106.153.227.37
Received: from mta-snd-w05.mail.nifty.com (mta-snd-w05.mail.nifty.com [106.153.227.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 202A5606A323
	for <linux-raid@vger.kernel.org>; Thu, 10 Dec 2026 08:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 202A5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nifty.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nifty.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.com header.i=@nifty.com header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=WRL8Qals
Received: from sakura.ysato.name by mta-snd-w05.mail.nifty.com with ESMTP
          id <20261210082510836.NWKI.117312.sakura.ysato.name@nifty.com>;
          Thu, 10 Dec 2026 17:25:10 +0900
Received: from SIOS1075.constellations.internal (ZM005235.ppp.dion.ne.jp [222.8.5.235])
	by sakura.ysato.name (Postfix) with ESMTPSA id 4C6CB1C0148;
	Thu, 10 Dec 2026 17:25:10 +0900 (JST)
From: Yoshinori Sato <yoshinori.sato@nifty.com>
To: linux-raid@vger.kernel.org
Cc: Yoshinori Sato <yoshinori.sato@nifty.com>,
	song@kernel.org,
	yukuai@fygo.io,
	xiao@kernel.org,
	yo-satoh@sios.com
Subject: [RFC PATCH 0/1] External bitmap to be placed on block device
Date: Thu, 10 Dec 2026 17:24:43 +0900
Message-ID: <20261210082448.389528-1-yoshinori.sato@nifty.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.com; s=default-1th84yt82rvi; t=1796891110;
 bh=zvTFtobWAVwoXu6r5Pg+kLhpL54btxm2Q9svOwuk+pE=;
 h=From:To:Cc:Subject:Date;
 b=WRL8QalsoN2jRfzpzFAc2RwH0ZaCRv1n45y5jP77lpb5aoyol+3hCLFstGoi75r+ur7WmpJG
 RD7jzgY0Cr8RBO2BOGsNxLa2+NiStewxGx+8NwX/AXK8YT1l26LnVGzPALm8pAwXGnfcoiLyxe
 gjY+T3t2mm8V5IKJQrPSoiEj2R4tlSDpdWA0RVVj5A0hlkbyxyJGUE9GOWVzxjpbj4/5+aKKil
 SJe39wLWFkdvtWg5hwCGWNxYklsByxGSrhPqrjmHPlet6pwAsMTMfwdiXRD+zYfIfMpUZsVVSu
 tl++zW6/zjXCpGaaLfrVZ5/xvcBTvn+34QmY6v+rnF3UGmsQ==

This series lets the md bitmap be stored on a dedicated block device,
as a replacement for the removed file-based bitmap, for setups where the
bitmap must live outside the member devices.

Tested with RAID1 (loop and Hyper-V/nbd): create, fail/write/stop,
build with a missing member, re-add (partial resync), check
(mismatch_cnt 0), and failure cases (zero/foreign/in-use device).
Throughput and latency were comparable to the file bitmap.

Open points: llbitmap is not covered; the layout is fixed at 4KiB;
non-persistent arrays have no UUID/event validation of the bitmap.

Yoshinori Sato (1):
  md/bitmap: allow the write-intent bitmap to live on a separate block
    device

 Documentation/admin-guide/md.rst |  32 ++++++--
 drivers/md/md-bitmap.c           | 129 +++++++++++++++++++++++++------
 drivers/md/md.c                  |  86 ++++++++++++++++-----
 drivers/md/md.h                  |   4 +
 4 files changed, 204 insertions(+), 47 deletions(-)

-- 
2.47.3

