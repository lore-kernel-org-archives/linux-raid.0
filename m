Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769639;
	b=eR+RigGNhGiS7uubw64Xcnzv70XBVqn3jDSI4QUFFuxwOw1Ba6PdZVYJUBlg7FqpCe9P
	 AWxyM1b27xa2LIl+5J3cjWUWDRXrUBqj6Z9DoJQL8xuE2mTOEzPs+y4YF9ig1mFEPhw6E
	 IvFlepfMhCkDhaRliV6fQnSfRHCyoMXJjLjrYfFO92cxM3TyTyOf35gHem/4XqECBOHT3
	 EIkTvmoKiEgT4yryxoTT7XJrF0qGJZjca7ybk+xR/nCiw/4QbsCszDfZIPbR4iZUnE5mF
	 F5FRiDiRWIM1ymGc+pPTVfs8FtTeGvx6QCvc5kvMFfpXNJXeK+TEuFOD95firAKC0wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8Wd1oHjreUy4ysXjYh7aK65UTCmkpoCwstKt13MGqHg=;
	b=OeqkN9wuT43hndrwsp+GJeuYMh/wHG5KgSwKI6Tp3NP8SlU1hV+VTDzMq0JoQwB6VO5I
	 L2jJ2AFjZ6+npDVm4ucU9yOMTCkch22QEhfeNfQoSLrPtK9JqRmAOPVZ6s+KveInAPKty
	 pyZ91WWkZzzkwqT3qzp5Gq9qGRPwQzcAPJQLh60qw/TWYgDnjoCPvMePrUQVq66dSo3zs
	 14tyh+nKoSCIuUSJnFiBbxhxEBYxp5emBUgXb95Dl7NTIi1IV6CNQoNqOPELqbWrowTAn
	 eLrLR9KppNt4xhIMsZp05axJa/lxPXbY0bnZYZY2Tjlbl/hXqq40ieyQwg+JdwAQI+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meshstor.io;
	spf=pass smtp.mailfrom=meshstor.io;
	dkim=pass header.d=meshstor.io header.i=@meshstor.io header.a=rsa-sha256 header.s=google header.b=XjlkaNOC;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33B92606A31A
	for <linux-raid@vger.kernel.org>; Sun, 20 Dec 2026 12:27:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33B92606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meshstor.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meshstor.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meshstor.io header.i=@meshstor.io header.a=rsa-sha256 header.s=google header.b=XjlkaNOC
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so34430695e9.3
        for <linux-raid@vger.kernel.org>; Sun, 20 Dec 2026 04:27:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=meshstor.io; s=google; t=1797769638; x=1798374438; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8Wd1oHjreUy4ysXjYh7aK65UTCmkpoCwstKt13MGqHg=;
        b=XjlkaNOCUVw1kPGoDEHRRB+kQklUCQG8es1CHEi1Aijaf8hzAevYfkucaOCDVuq+dQ
         lHw3V/VTeGYycJsioXGP5jTab2ZohtOfeHPk7cHN4bM5dqxLgOhotjBnkukJs9eXPuYp
         e4bs8OCJtvgBD8JJZ2i0Mn1upR6jfwCyr2B74qfNU1o5JoK7/WUX/BmLqTsqfmk+0F/J
         1HmZfay9EMSYSkvHW1JEX+2jYNSh/G+U/8OkY/yIHmIH0gpchvletCrkeGd7iHzy+++F
         kkBRdM/FY6omdYT35o8HakND82C6+qHRk90G/kymnPfjO/2lhXw5QeIJUePXuTRxBDhH
         Gl1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769638; x=1798374438;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Wd1oHjreUy4ysXjYh7aK65UTCmkpoCwstKt13MGqHg=;
        b=fscT32o7z+j+JYWHJ1CbKOBPLCl2otDDs9dh1bWsn/YPncsQGvmsm0B5MQUrKJ94mo
         X35+Bv/t4yI0bVxazQltX569FG0MvnoDbqOZil8OI323RhUFqH2CJTuEK9IZCIZJ+hvv
         PfHqUQUhUCHH3KJMzYyhNw57ds4enT5ALkLlJ873oCrKIBiEEzC2yqZkKAQqChjbEGka
         RTDCaW0tG7ST2ipSdp/MR69zPaq1vc2hqYwsK+4QO/5QhV6To31lnudmSzcvG5TeojbM
         QTumVmZMCJLZG2kBk0x71aE/vvdYlvvW9r1g2qJeftI9MXF8aXFGoZKBrpiuZpKRbyO6
         KimA==
X-Forwarded-Encrypted: i=1; AL+hErHYJae31VqaFAj1SaumuONKPXLWefum8lymGyYK7ARwqgaDqrPxKHfP8Lod/vv6xvuH7DCi3M7jcDpR@vger.kernel.org
X-Gm-Message-State: AB4q+uFiwAzFYpdGBODdPyuZnoAzr73dlLqCP2N7jgRxKBa/WoKOmrVN
	Gzq6Mn9IhtONL1wd1dzQj1CR+Xzd/wWRSSYDqUB3OwO7+XZSbcDs/XE6m/oVGzkMPw==
X-Gm-Gg: AZFdTZenAjAMhqW9h/eEsxn5agHNxYZDiW1Hg2cYUOPaatAT+LyFRYgt/VQR088zFqk
	g8zcCTL3cN5qO86kfT3pQYlmtsLHpYaPNzEy6uJ55v84Gv9aH1TeAoOhFwI9lTAn5mIIZoWjkVp
	5q6YDnF6tWihmJDdA5SjGlZtY41a5GRUhyq6nDI3QTBemG5BkJzYfHo9+8WiNL1A2haiEP5Jbgu
	WE/BuOl3CXlfSRAOEKn6GOA/3EgaNpXFBGJf0lDbRHRLBE0YpqL7jv19fO6Ykzl2p4+IGsqCRfC
	XjXMGdq4qXW14AjdlmoEplN2CVU+bD/P7xKCjp1U/OWco4wcDB5F2TvSKC63Q4mD0WkcnhRW7vB
	vqBLvjw7pxqIzwixcljXTjC9RxcEb5NgVBu4FZgtK+yf3migGuqMYiL5SjPaUQ49J9f/7EPimNO
	oRznxFN53qlOdEOF96nn2IPcV6o4nNoCb9hcEziaz2/wIQLeHVQo1LdgsjXhEqy987kY55MZLn2
	G37SFizLO7PSNzm45ui6YqJwLFmRtSi+vu4rsXsBvFIZMH+DZJZInN3sn0qbI6cn72sVbpyxYXL
	Ct57HWklHI7+S4hr6ORMSdTuRVCqet2AoE5Nf6D70rQ9k6P936lwKSt5CHd0
X-Received: by 2002:a05:600c:83c8:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bdb28a92d4mr71956435e9.11.1797769637664;
        Sun, 20 Dec 2026 04:27:17 -0800 (PST)
Received: from ai-pc ([85.94.190.204])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm139018455e9.7.2026.12.20.04.27.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:27:17 -0800 (PST)
From: Mykola Marzhan <mykola@meshstor.io>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	Miroslav Cimerman <mc@raidlab.org>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] md/raid1,raid10: fix data mismatch after a bitmap write error
Date: Sun, 20 Dec 2026 13:27:00 +0100
Message-ID: <20261220122702.238346-1-mykola@meshstor.io>
X-Mailer: git-send-email 2.53.0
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

If the bitmap write fails on one rdev and the power is lost before the
superblocks record that, the rdevs can differ after the restart without
a resync. Patch 2 has the details.

v1 merged the bitmaps of all rdevs on load. v2 uses the Blocked state
instead, as Yu Kuai suggested: the write waits until the superblocks are
updated. This also fixes md-llbitmap, which v1 did not. Unlike v1, it
does not help arrays whose bitmaps already differ on disk.

4k random writes on null_blk and on an Optane drive show no measurable
slowdown.

The patches and the tests were prepared with the help of an LLM. The
reproducer scripts are available on request.

v1: https://lore.kernel.org/linux-raid/20261213193139.515148-1-mykola@meshstor.io/

Mykola Marzhan (2):
  md/raid10: fix deadlock between resize and a failed write
  md/raid1,raid10: check for blocked rdevs after the bitmap flush

 drivers/md/raid1-10.c | 42 +++++++++++++++++++++++++++++++++++++-----
 drivers/md/raid1.c    | 31 +++++++++++++++++++++----------
 drivers/md/raid10.c   | 35 +++++++++++++++++++++++------------
 3 files changed, 81 insertions(+), 27 deletions(-)


base-commit: e6a5c9f5756f762a884d847f8a38ca8dd7ed7ab4
-- 
2.53.0

