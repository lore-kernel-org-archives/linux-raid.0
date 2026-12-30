Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624640;
	b=39JzX8gZVeFIWykLxb9jOYAzns4OyE9cK8/BLIFcoK984R8K3QLaCrZ6oLudwEIs+ZPd
	 64/P6WUILjlUIB9Q20vjJBNPNAN0GqkAJ6O4caG0XwMG4UXzDpBfQuMtyHgCq6ZDmkv+g
	 EaqEZtwc7iwqMfY93VwChMZtTMHif7NnPCfPRiGHMLB9qhcSi3UTKBPYKX7VXYT9kcct1
	 lhryqppBd342Vn+ys1AALrrAVmW46Tk35Yew79fdwtx0xqC9uDD4vEvw8egkjINB0IBIp
	 7kLZ2Xbf8uIp35K6jvXyyIVyepzPVKe0osOBBfxy/2fFGelpfu65R8nYMtTcmduFEfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624640;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=0a/wEbKIawdDWrRBYuH1vLeZ7sowlcxA+mNtQUY0OMQ=;
	b=vnM9Nq9ZteLThQeR+IyalucIoi5FAKne5WUQK9pq0spagKTrYBHqEKjkNQQw31yfUN6F
	 FcaQrNItPYV9jCJ3HX09xsjgWGeL8Mjf2lsbc1X+RA+joufFCxgNxP2sKQDevZK1rSuoE
	 ZgJW4poMBxr/+SruEG/oyMCeqlVZuTTbx7HW7NzQ/o8pyn1h1YRWMIXpXibU61RTOeU9Y
	 FPRxy/1LAny4XGVL7yf9ed5JtAu/xSCVe98Ka/OSCGAm/kWROC8VS4lgl2Z8i+T6DrLfj
	 msJCmM/lXLtwTakF3ICjMajwwFjlboNerruvTSK9hT5imuhMnLOXDd0gcJ/xJMUHuFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SSpgRQSX;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 734C0606A68F;
	Wed, 30 Dec 2026 09:57:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 734C0606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SSpgRQSX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=0a
	/wEbKIawdDWrRBYuH1vLeZ7sowlcxA+mNtQUY0OMQ=; b=SSpgRQSX/FwTTrZjl0
	e5kZNdzbDMHbUzcyMeRjCWRJOXWV8CFf/EIj7nbYQbVeKB8ElloKRAYq9F97QDcU
	149KiCSGBCRnP1k9pXnLVDtkOtg6rjK0xRLjnRwpKpJC0NeKa8WK9K4CQtvOZnDR
	yQfbrOzqVJL/vh6jS/y5mytj0=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3H9Vd1TRrjJNfSA--.47830S4;
	Wed, 30 Dec 2026 17:56:50 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v5 2/14] md/llbitmap: wake up IOs waiting for the page if suspend timed out
Date: Wed, 30 Dec 2026 17:56:31 +0800
Message-Id: <20261230095643.801655-3-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261230095643.801655-1-dayou5941@163.com>
References: <20261230095643.801655-1-dayou5941@163.com>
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
X-CM-TRANSID:_____wD3H9Vd1TRrjJNfSA--.47830S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7KFy5Gr4kuw4xGFyfKw1kuFg_yoW8AFykpF
	WfGr4FkFs5JF42ga1UAwsxZF1Yvan7trZ3Cry8Aas5Za15KFZ5tw48GFW0q3Z7Crn5JF98
	tw45Wa93Ga4UCrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jqeHDUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC+QJ1JGs01WJ-agAA3X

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
 

