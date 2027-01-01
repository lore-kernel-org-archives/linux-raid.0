Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798768746;
	b=vn7liGUEA0bX7QuCfpG2UoIC5C1UVhIMAsO97ZI1Jn/abmgneJeI5ZiJPx1AL2/LOxJk
	 vfLSP+2obhf5aW1v0Xfz338EK3HHdxrZDKvzUjEL6ieRr5dZeYg7nhzALHQgwsowORtCj
	 asEvyw4X3V2iTsTaU1qON4edUaEDMCkTy60IhIY/oIggNJvfxqog7Ke+W0qMEF3N030je
	 IeH1M7hKd+ymDOEn1X00h2cCMKKG2LFtMriXkPtwQMLOg71/lWQVNiiRU7jVLNmmaXu1q
	 Nqoa8vJL7oydqbpFUWLXqn+dxfGXCOqDm7JOeGSDlSmxB6rGFQFPrTTrHpVM7USQYUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798768746;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=0a/wEbKIawdDWrRBYuH1vLeZ7sowlcxA+mNtQUY0OMQ=;
	b=DwafkzYbI7lqzD+JqiAE8J50xb0kBCCOYyx8H6NDv6Z00Cvag/JNyc1RlwwAfNcnL1PF
	 paXRxS/p9RrJW8GbfLIbowhi8Vr0REL9mqeduyZtVviMHa6elRoJErW4JVglPA15nxndJ
	 E6aS/xf/Yk4D9c/jXNoNuDBhI1C0oKqnDAXhQglfy3IeBaZcuZkG7zMTfadtMFzEvzTXf
	 xYGGApihu2D+Wk+9nOdRR3cN36mgn/Wu8KnOwgq9sSQLPfQF1QG708Z+IrD5qOVJJf1xk
	 i2xa9pk1PRW8B9mSayDBuoqMRyml0YUG3TTAZYxBJAWtU3YZK/MgFaxUpalk4fk7V/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lYthYO5N;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0FCD606A31F;
	Fri,  1 Jan 2027 01:59:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0FCD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lYthYO5N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=0a
	/wEbKIawdDWrRBYuH1vLeZ7sowlcxA+mNtQUY0OMQ=; b=lYthYO5NHCddpivxAH
	ZEDbseiJ8eAedAQ/noHq8OmBfXDB+gItRgkcmRWZAjnXABrRz2F1oC4a+VrE8/KP
	74PLHBg1zypH9jbDbA54uQJ3Y7PiDQgypDDtPfCR8HUUJ343uoF91XWvm+kCjBYT
	d3RTP/eXbCRTnty6JXFaXPrPw=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAnlYJQCDdri4ysPA--.21995S4;
	Fri, 01 Jan 2027 09:58:46 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v6 2/12] md/llbitmap: wake up IOs waiting for the page if suspend timed out
Date: Fri,  1 Jan 2027 09:58:27 +0800
Message-Id: <20270101015837.38477-3-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20270101015837.38477-1-dayou5941@163.com>
References: <20270101015837.38477-1-dayou5941@163.com>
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
X-CM-TRANSID:PygvCgAnlYJQCDdri4ysPA--.21995S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7KFy5Gr4kuw4xGFyfKw1kuFg_yoW8AFykpF
	WfGr4FkFs5JF42ga1UAwsxZF1Yvan7trZ3Cry8Aas5Za15KFZ5tw48GFW0q3Z7Crn5JF98
	tw45Wa93Ga4UCrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jq0PfUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC+Ra-bms3CFYAPAAA3A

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
 

