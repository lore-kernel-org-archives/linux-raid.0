Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584102;
	b=DtQeDSN6yPt9CwvE395jsMd591yNZM+C9/oV528MjtgE6RjrbEB2XtUnrRZx0GHyvQZ/
	 6hy4AmkEobTFiBFb5mFxR6MAaIuVvhuSQQvLjGKYpPGDuFaQ7IAZYt3fmrY5nMR5YN+1j
	 1L2udMlumm7cKGwKrbjnR/nV7jZXxlsO3gQeIE1QY/Z5MCbzvR/SqlR+y5njR0OU9sMzh
	 85K7mZm54AOWl68/k2+eh8bcFafI9SWECZ3trMXNm98h5Uj10CZ4Olf7snsJ+0v4u5gb5
	 8XTq3MpIbdlXBiXeKLt58lTqrgKDknuer0iZptPOCxazGHqsYajXAt8/IYLaWfK+zDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584102;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=qK0QF/uxtyp+jjS1LcWoATZC3R2Sy9Bka/QEshwDU9M=;
	b=oeICirnzqFSIczXxOmEXkB/83AzP2f+RJ1Ly7z0xWTogEm3yrgBmig+qgexgaN2ia+2R
	 qtpSDe+2vBF2BPY6i431Yikdbv+zIOYXapQ72SixkEmMb3jYnxpN/0BZpiVocTPYQEk0T
	 5mb11YFHn8j3JA4pOnHdTn/GUV6M+LuEOEmQIUZBRqObw7+dGi7SDTxshIzUlsURWKIVh
	 pdmTcRPiRaB1KsqVpyukHUfSGPkdkqfjXB8HiPBVxApBA4xY+EBHrMRPn5jJIL2eGYqJt
	 08dlG0dZoFe7kRYYMThAMA8ZOFouaFuONM3n+Dyv4fdGzpnQN7Ex3SxgkAqowXc50MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="IHVOBV/l";
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ACF6606A332;
	Fri, 18 Dec 2026 08:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ACF6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IHVOBV/l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=qK
	0QF/uxtyp+jjS1LcWoATZC3R2Sy9Bka/QEshwDU9M=; b=IHVOBV/lWy3KSprNCC
	P5krvLWhCLONLEPyDBasAxNPUm9ZHlwyqlG0V5UOX9pz8PAdOkgSWIZkm/AV7U9s
	PowSZ7FF/w+sbTpHycL69r9fOu1r86Vi/0EXpUYGiy7y8ibF3pWDBEZdFWp2qLzz
	IBfzCXWB83rKdxR12iwbIUGxQ=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgCX6G_E9CRrX3Q_Mg--.22941S4;
	Fri, 18 Dec 2026 16:54:31 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	--cc=linux-kernel@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH 2/6] md/llbitmap: wake up IOs waiting for the page if suspend timed out
Date: Fri, 18 Dec 2026 16:54:21 +0800
Message-Id: <20261218085425.1168894-3-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261218085425.1168894-1-dayou5941@163.com>
References: <20261218085425.1168894-1-dayou5941@163.com>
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
X-CM-TRANSID:PygvCgCX6G_E9CRrX3Q_Mg--.22941S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7KFy5Gr4kuw4xGFyfKw1kuFg_yoW8AFWfpr
	WfKr4FkFs5JF42ga1UAwsrZF1Yvan7trZ3Cry8Aas5Za15KFZ5tw48GFW0q3Z7Crn5JFy5
	Jw45Wa93Ga4UCrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j3mi_UUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3QdSAWsk9MepTwAA3T

From: Li Youhong <liyouhong@kylinos.cn>

llbitmap_suspend_timeout() kills the percpu reference of a page and
waits for in-flight writes to be done, so that daemon can clear dirty
bits for the page. If it times out, the percpu reference is resurrected
and the page is skipped.

However, IOs that hit the page while the reference was dying are waiting
in llbitmap_raise_barrier():

	wait_event(pctl->wait, !percpu_ref_is_dying(&pctl->active));

percpu_ref_resurrect() doesn't wake them up, and if no other page is
dirty but not expired, the daemon timer will not be armed again, in
this case, the IOs will hang forever. And since those IOs hold the
reference of mddev->active_io, mddev_suspend() will hang as well.

Fix this problem by waking up the waiting IOs after the reference is
resurrected.

Fixes: d119bd2e1643 ("md/md-llbitmap: fix percpu_ref not resurrected on suspend timeout")
Cc: stable@vger.kernel.org
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
 drivers/md/md-llbitmap.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/md/md-llbitmap.c b/drivers/md/md-llbitmap.c
index 1c9fcc746ec6..8af29a06e5c9 100644
--- a/drivers/md/md-llbitmap.c
+++ b/drivers/md/md-llbitmap.c
@@ -1112,7 +1112,13 @@ static int llbitmap_suspend_timeout(struct llbitmap *llbitmap, int page_idx)
 
 	if (!wait_event_timeout(pctl->wait, percpu_ref_is_zero(&pctl->active),
 			llbitmap->mddev->bitmap_info.daemon_sleep * HZ)) {
+		/*
+		 * IOs that hit this page while the reference was dying are
+		 * waiting on pctl->wait, wake them up after the reference is
+		 * resurrected, otherwise they will never be woken up.
+		 */
 		percpu_ref_resurrect(&pctl->active);
+		wake_up(&pctl->wait);
 		return -ETIMEDOUT;
 	}
 
-- 
2.25.1

