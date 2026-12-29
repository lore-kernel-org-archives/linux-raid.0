Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510683;
	b=wKoV55QQmtGq5AfONklisGX4EQX4pqapyt166i/Dgp+WtnrkBjmLhnUjV5sjZyymoCQc
	 sQL2Jx7ni2F8WdwdwwA8KhES5EhJUh70st1xs0WsOCO/FXvHVLC5jopiAyXXg8F1r/gJJ
	 iz5EkX7Opj+HhsyHiKqxEQcXmYB3mAoUz4N66u+YQxSPNvKA68M5oiFa8lnpfOnT12Llk
	 rzkUWggTpWcIDFQl/RL1FPA/+Y1BoSBf/5GXsCGjGT4Rd7bNPlNTErdt7WpYIFyhByvDW
	 PvztXqd8+JMT1LfPTGh9gfivsNLXM8QbSSIhXfJXwGyDkj9f8cJIwEkgpk4cMx6miCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510683;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=0a/wEbKIawdDWrRBYuH1vLeZ7sowlcxA+mNtQUY0OMQ=;
	b=m2cJlQgPp4pixmQDDCRkgVzP5lbOLpO4uiQpHYmErySSyIajNoKB/Wmev6O7YW3srk+8
	 h0F2fWz3GiIAH/Dh0O0YwV//KZQp+dFCABzSAX8qWClkUpiTKxL3zqKG/FLwTsl3S3tSb
	 VH9/QMrE1BCM+5pAg8fWzLAWLo80ezDPD4SgKvT57x/FH/ODeV3M/KZkk65fXdQW0RLjE
	 dJsSJ6DB72iOxOr7n/YJSd303sn361JJCJIJHYFvhj+kSHkQG3FBhJ77yfphDmpS8OaM7
	 3QnbczHwS3UUmNoa8ozrHL9yIZz3ivZPs493oDiGYuRShJVXN1gNb3Dj14Q/6zkyImg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gmiY0ael;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B966606A31F;
	Tue, 29 Dec 2026 02:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B966606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gmiY0ael
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=0a
	/wEbKIawdDWrRBYuH1vLeZ7sowlcxA+mNtQUY0OMQ=; b=gmiY0aelh0jEtDSVQ6
	JYqSbRoeM6q6LF8F0vF+lIZ4Vn2FyRzNY+w/8blRu3GjfwfM3I3mMBhiFXxdRL2e
	z4RBTPsWCMV1Vf8mtYFSXbIT8XUr+JuZU0rrZUfoZ5uGlaYk68k8i6QqwrLushUR
	Oug9/pLtwuzGGU0CoVCSK/l+Y=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD3F+5AGDNr8r1mRA--.34977S4;
	Tue, 29 Dec 2026 10:17:43 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v4 2/14] md/llbitmap: wake up IOs waiting for the page if suspend timed out
Date: Tue, 29 Dec 2026 10:17:21 +0800
Message-Id: <20261229021733.3418651-3-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261229021733.3418651-1-dayou5941@163.com>
References: <20261229021733.3418651-1-dayou5941@163.com>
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
X-CM-TRANSID:_____wD3F+5AGDNr8r1mRA--.34977S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7KFy5Gr4kuw4xGFyfKw1kuFg_yoW8AFykpF
	WfGr4FkFs5JF42ga1UAwsxZF1Yvan7trZ3Cry8Aas5Za15KFZ5tw48GFW0q3Z7Crn5JF98
	tw45Wa93Ga4UCrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jqeHDUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC+Qe+bWszGEe-NwAA3i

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
 

