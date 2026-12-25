Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=106.153.227.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798181157;
	b=YVSXIp0Im/lHdjrYQ0l+x7JrydfN+n2pz4I9cc66FdO0UDijctfBkOAkGUBUkghlumXl
	 rK3FdxHlxEgGImhp0yUZcvyzlexWDhrWD3Hpcy25YP6mSQ5YcundBVlgFVTQJVzRSkw5+
	 ijvOfxatQZnyfv1FQu1kxZOU8nm4GN8z1uyoGtgMbT93h1MSixl7K8owZwMKjRcXQaD5C
	 gBcCeMy74WeRYZsfWDZ0risI6jApfn2AqhYts5ZPA9wsFnX0EDSaP6khlfsXLayrp1P8W
	 LFUfrbFXmqfxEGJkVs+b1ycIEfgXBsaL7C1RAliBBsGSgD8tFT09zS8i472Gk4dnn4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798181157;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:DKIM-Signature;
	bh=bwVH95Revd5XPbQbuVMFyLtz91q7Zerf+6dmlTkFwX0=;
	b=c1+DIjFm8w4mvGucJ1evCtlj1/yrxsbqzTk9eBKSf3ZrUofPLNU2pULtrkZnIS6LIMJu
	 cJF6C6llXamIIDRNCW2cu3lHy0PI0DnDiA7D4Vg/AcOJn0076ZzQt2Ckm0z6rwx2dyHOL
	 XTnZsA/5Dysne/itvk+oqq3iAkb4LD03akOwilQ4kRli2mcKQ7anGwyyUUkLyMPQ1SqZu
	 t8ZifWlxekrQI5l/xs9SJ6t9lFjUyeXja1pBoCqc9/OlAf0X417nLBki1UaKwMv7SE+/k
	 Xq/qtaory/sOyXfD26cs/Ki5q6JfjhnB0msal8+kJSXK/Vpgq3xxsx7XTmIihcHetJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nifty.com;
	spf=pass smtp.mailfrom=nifty.com;
	dkim=pass header.d=nifty.com header.i=@nifty.com header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=XYZEbUP6;
	arc=none smtp.remote-ip=106.153.227.42
Received: from mta-snd-w10.mail.nifty.com (mta-snd-w10.mail.nifty.com [106.153.227.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 176E8606A31A
	for <linux-raid@vger.kernel.org>; Fri, 25 Dec 2026 06:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 176E8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nifty.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nifty.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.com header.i=@nifty.com header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=XYZEbUP6
Received: from sakura.ysato.name by mta-snd-w10.mail.nifty.com with ESMTP
          id <20261225064547219.KWCA.44671.sakura.ysato.name@nifty.com>;
          Fri, 25 Dec 2026 15:45:47 +0900
Received: from SIOS1075.constellations.internal (ZM005235.ppp.dion.ne.jp [222.8.5.235])
	by sakura.ysato.name (Postfix) with ESMTPSA id 9FE8B1C022E;
	Fri, 25 Dec 2026 15:45:46 +0900 (JST)
From: Yoshinori Sato <yoshinori.sato@nifty.com>
To: linux-raid@vger.kernel.org
Cc: yo-satoh@sios.com,
	Yoshinori Sato <yoshinori.sato@nifty.com>,
	song@kernel.org,
	yukuai@fygo.io,
	xiao@kernel.org
Subject: [PATCH] md/bitmap: keep dirty bits of a degraded non-persistent array
Date: Fri, 25 Dec 2026 15:45:40 +0900
Message-ID: <20261225064542.13296-1-yoshinori.sato@nifty.com>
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.com; s=default-1th84yt82rvi; t=1798181147;
 bh=bwVH95Revd5XPbQbuVMFyLtz91q7Zerf+6dmlTkFwX0=;
 h=From:To:Cc:Subject:Date;
 b=XYZEbUP6qMfBJAFNvXJy+g2Pdr711PE5knJ4S+wlcVW8+lZYLfr5cY6lWoKvzYvCillilcl9
 /HiPNoIjsi8PYVuHOXL32UhHuStfHyIacILntYouD2ApQ62naGkNhQCk0q7Wc7PwfABpe9bjkc
 yQkOqyjaNdjkD4IiArd6wEDWQlMclVssZw7WyqTyr5kSycC84yBmTX4kooNhC6aLjdOgHknAIS
 oKuXpPnj3KFez69m4xPJeoZwYYNsqOScH2g48ze3EgY6+XhGLzhdqQ7aVpv0d8lTxFvRNImmY4
 9nQOjU14VVPYMV2BccCENHeXcAnuY6yQUk/yuVG5L8dFU9MQ==

When an array has no persistent metadata (e.g. one created with mdadm
--build), mddev->events restarts from 0 on every start, so comparing it
with bitmap->events_cleared saved by the previous run is meaningless.
bitmap_load() uses that comparison to decide that no dirty bits need to
be kept when a degraded array is started, and as a result the dirty bits
are dropped.  A device that is re-added later is then "recovered"
without copying anything, although it missed the writes made while it
was absent.

Seen on 6.8 with mdadm --build and a bitmap file: the bitmap file had
1024 dirty chunks after the array was stopped, but after it was started
degraded again, --re-add completed the recovery within about a
millisecond and the region written in between differed on the two
members.

Only compare the counters when the array has persistent metadata.

Fixes: 6a07997fc34a ("[PATCH] md: improve handling of bitmap initialisation.")
Signed-off-by: Yoshinori Sato <yoshinori.sato@nifty.com>
---
 drivers/md/md-bitmap.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/md/md-bitmap.c b/drivers/md/md-bitmap.c
index 8adf6ddca3d6..dd26108b4878 100644
--- a/drivers/md/md-bitmap.c
+++ b/drivers/md/md-bitmap.c
@@ -2237,8 +2237,8 @@ static int bitmap_load(struct mddev *mddev)
 	}
 	bitmap_close_sync(mddev);
 
-	if (mddev->degraded == 0
-	    || bitmap->events_cleared == mddev->events)
+	if (mddev->degraded == 0 ||
+	    (mddev->persistent && bitmap->events_cleared == mddev->events))
 		/* no need to keep dirty bits to optimise a
 		 * re-add of a missing device */
 		start = mddev->resync_offset;
-- 
2.47.3

