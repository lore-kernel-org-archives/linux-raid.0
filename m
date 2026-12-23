Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996222;
	b=PIVqCe/nNKn7Q80wurO2+ql4JvO5chofIa6MX7dJy//0bCPDdwCuI1xmrUeAaFSbCzg3
	 jNzFBhnriMqN/iAT6TrDMB0KvgdDAqZpMAdsFJfScw3u2xQGCoUkBnQT155+pnQjoWZsV
	 sR3DvUG6KY8oBU9UXFOKlycF4ezZwG2zk8wOPhNfYIGpLQfDmB4n8x8mEwZDCcS4LiCvJ
	 taUVHleFcvfzkhPkH9toeKH26L2Uw9TLkoOlBvRCFU4IbkNMDumexgz5sEQRGLJR2n7iy
	 8JQ3ucXlXHjgXD7dA0ZRYW/Frp8CpsUAJX16tOVbqw77Ljo2Hx0tWKWtGDtUnzHeQHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996222;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=m0GPUQk8Ha/6A8vOATQ5ObvG3dDPlNMb6j+MOdsAyu0=;
	b=V3ORBAB1OgyYF/JuzASwrSwerXvvsXa7EOwaaHElCUjLam5MAorEn3VBGNVBJN3er04T
	 XZ6jCKg50wjCnXuYt0OZAAUtKPQe60vh0WXBqBLxd8kfweX1Qw0qlIwma4JaShB/jsdpD
	 eVsiopyOTjhJ2gR2cN0UxxBKjhoQuZUgr35R9ftzCusJ/Lcou9BFI216x6o0PtVugnskJ
	 L+gX5UesuZLzR1qokxC832G9lLFwKLPLO89D8bDKoeE3AR+BeqZGl6Gmo6QvK8JeIWAEM
	 IeGbmBGYpkLBUxJZpxgqZMSl9jtl9DaES/aYnv7Vec5vUGbE/P/O34ZilYY6zFOmQyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="jFxvM/t6";
	arc=none smtp.remote-ip=115.124.30.119
Received: from out30-119.freemail.mail.aliyun.com (out30-119.freemail.mail.aliyun.com [115.124.30.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 229EA606A334;
	Wed, 23 Dec 2026 03:23:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 229EA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=jFxvM/t6
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797996219; h=From:To:Subject:Date:Message-Id:MIME-Version:Content-Type;
	bh=m0GPUQk8Ha/6A8vOATQ5ObvG3dDPlNMb6j+MOdsAyu0=;
	b=jFxvM/t6BEFX+3K4xj+TX0CRtCsVUyOh4Aa3hw6aRA2s34a/LPbSLk7zEJ6DruKx8ve+LartZbZgIVpJ9N1R9nb2a+N7FU9N7xQaF0h2D4bCBHiWNw9TCCb9MD/+v+bWCIAp62xSZsjNUSR9+PRq+F50iPiPcryOUn3NdpMGcHg=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R691e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033032031034;MF=yunye.zhao@linux.alibaba.com;NM=1;PH=DS;RN=16;SR=0;TI=SMTPD_---0XICNm5Q_1797996217;
Received: from j66c13357.sqa.eu95.tbsite.net(mailfrom:yunye.zhao@linux.alibaba.com fp:SMTPD_---0XICNm5Q_1797996217 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 11:23:38 +0800
From: Yunye Zhao <yunye.zhao@linux.alibaba.com>
To: Yu Kuai <yukuai@fygo.io>,
	Ni Xiao <nixiao@fygo.io>
Cc: Yunye Zhao <yunye.zhao@linux.alibaba.com>,
	Song Liu <song@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	linux-raid@vger.kernel.org,
	Li Nan <magiclinan@didiglobal.com>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Alasdair Kergon <agk@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	joseph.qi@linux.alibaba.com,
	Greg KH <gregkh@linuxfoundation.org>,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6.6.y v2 00/19] md/dm-raid: fix reshape/suspend regressions
Date: Wed, 23 Dec 2026 11:23:37 +0800
Message-Id: <20261223032337.51506-1-yunye.zhao@linux.alibaba.com>
X-Mailer: git-send-email 2.19.1.6.gb485710b
In-Reply-To: <cover.1797408897.git.yunye.zhao@linux.alibaba.com>
References: <cover.1797408897.git.yunye.zhao@linux.alibaba.com>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Kuai, Ni Xiao,

Gentle ping on this series. v2 was tested on 6.6.165:
shell/lvconvert-raid-reshape.sh hangs on the baseline and passes with the
series.

01/19 ("md: cleanup pers->prepare_suspend()") is the only point from
Sasha's review still open; the other three have commits picked already.
The patch drops the 868bba54a3bc suspend/reshape protection. Upstream
could drop it only because 4717c0287522 had already moved every suspender
off reconfig_mutex. 6.6 still has the legacy mddev_suspend() callers, so a
suspender holding reconfig_mutex can deadlock in the window where
MD_RECOVERY_RUNNING is set but sync_thread is not registered yet.

Before I send v3, which direction do you prefer? Sasha needs an md ack on
the 6.6 adaptations, and the 19/19 bi_status fix has to land in 6.18.y and
6.12.y first.

 A) also backport the suspend conversion through 4717c0287522: 54 patches
    (52 faithful backports, 2 stable-only partial backports). Locking then
    matches upstream; the cost is the ~18 extra commits v2 did not need.

 B) keep the 6.6 locking and add a 6.6-only reshape_interrupted() check:
    26 patches, much smaller, but one of them has no upstream equivalent
    and the void md_write_start() then relies on MD_ALLOW_SB_UPDATE
    clearing MD_SB_CHANGE_PENDING without reconfig_mutex.

Happy to post the full A and B patch lists, or to run any test you would
like to see first.

01/19: https://lore.kernel.org/all/e2d3dbac7359878caf187380f47220c5e2cae947.1797408897.git.yunye.zhao@linux.alibaba.com/
v2: https://lore.kernel.org/all/cover.1797408897.git.yunye.zhao@linux.alibaba.com/
Sasha's review: https://lore.kernel.org/all/2026-12-17-1-daily-reply-0001@kernel.org/
6.18.y: https://lore.kernel.org/all/20261216130454.61083-1-yunye.zhao@linux.alibaba.com/

Thanks,
Yunye
