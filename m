Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019843;
	b=L5Db9TGKp0EWwKGbHBg5lMq9E+ZZYObp0oRatKSseqH1DL8Zbzv2ktskYTAVKXQfWXLP
	 59INBruTEJKK/M4NMQosGyOqIVY20M4KahJzD8V5S/t7Bc0s9T+BigQe6dU7xrFYysDFG
	 u/ikYqN0mK2HoSuOlosHDBYFElFcNHXDCEW9BLM1ZzDIHZuL4+ZcOAlv9l/4/pWiwehHX
	 paLPVpnDNliA9O/8SScarQfTQRgU+d9v2WyYv6cbxQSCUlBRk5me4vhbQfM0bAfpzRA3v
	 /KxGSrinCy3LzVdEn6r/BcX1KzIdKqKpXv4I7kvNs163B79zIjCUCsui3+Ohm7dunGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019843;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=qK0QF/uxtyp+jjS1LcWoATZC3R2Sy9Bka/QEshwDU9M=;
	b=GEJUv9GtzzK8T0eP0wl+ZdJhsTukvjUOawyNuUHgiBcv1nO3cylIq7gohd9lfJCdRtYA
	 i8LrswSUvB+1ZTUtL58cIzI73+1QcAg1/paLzopZquvJfOyfiMWd6nNX0yZ37nbHQJSxr
	 F1ZEKsbNm+KHCtzWWDwVXhCr8vS4Zjm1RrRsG22QXJTeREg1oUOiPYy0BJBQh1xUb0aoo
	 2knndI2OD6hEXQtW6u1Vg7A4XWhJwY6MReQOv/LM+Owmht/w9y2XHmUtpefpHWPKY+pBd
	 ZaT1z92X5//TSLwJ3D/fDotXWERhPsNu/EU415YK3ZbFQa15FK0uOjaJ9OIZi8skSYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="Qn/Q5a0B";
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 528C7606A31A;
	Wed, 23 Dec 2026 09:57:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 528C7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Qn/Q5a0B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=qK
	0QF/uxtyp+jjS1LcWoATZC3R2Sy9Bka/QEshwDU9M=; b=Qn/Q5a0BCvFUrHVSkm
	LykW0d/UNiLZk0nkrh7L0vVQZkPF61cpYKcRfbI4WyBlK7GffwK0HWLJKWZsNoeO
	eER2oo15Y3Jdel5/GJ0k3xkcrgycamShLrq/ljz99nSuS+AvqpCpuFa+q3ROSz5b
	KZVW4GboXf82NeEWLVnEVmjac=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wCXXMzpmitrfaD0QQ--.15788S4;
	Wed, 23 Dec 2026 17:57:03 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/9] md/llbitmap: wake up IOs waiting for the page if suspend timed out
Date: Wed, 23 Dec 2026 17:56:47 +0800
Message-Id: <20261223095654.847848-3-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261223095654.847848-1-dayou5941@163.com>
References: <20261223095654.847848-1-dayou5941@163.com>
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
X-CM-TRANSID:_____wCXXMzpmitrfaD0QQ--.15788S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7KFy5Gr4kuw4xGFyfKw1kuFg_yoW8AFWfpr
	WfKr4FkFs5JF42ga1UAwsrZF1Yvan7trZ3Cry8Aas5Za15KFZ5tw48GFW0q3Z7Crn5JFy5
	Jw45Wa93Ga4UCrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jqeHDUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC+g+HNmsrmu8RbwAA3P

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

