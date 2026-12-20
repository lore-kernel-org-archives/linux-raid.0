Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797772406;
	b=tnAx2fdD/G6nvO8OQjKAQtCcmbUiFkkIBNdViWMxfBMZmao3xC4MaLOdWyno61xm+TJ2
	 1HXhCJZVwsNvvPtV61YbwU7azH+TQFsuJvwAF9ifQAblj60eZ5uHoN8rHiFnxD72qNnvY
	 nkQPhV7igeRk9k8CxuWO4Y7zOIP5sbYFUX8X5pHtOz45chqcP/idCTMS2lS82lRW/NMGn
	 QMZRfF9M4WHCcJFOMc+aJwf+KSER/kZmS6UcN05SyVcRBv2M4jvAXCxLq9NEs74mw7Vmc
	 0+sf5ZiI+UTAyKBtqlhZKCXFJtcSGGHXEcquklKD4neQ1U7thqdzSg6F+g2nX5pZa9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797772406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m7Zc7mEPIngEe6Ap/sV0VKt2D5MixbvvJ4FJUAD26q4=;
	b=cHmEwjX/s4ZlGrQKPikJ1psTlRtsQArliS64vBGe6qDBQc2uu/xjLA+afAFluAC/GZfG
	 Tnal/3d0YB/snAok9OwmlOyFqNFTlvTt6GmLGPzPc/I8mcesuFctMF04ztT5X1mnkc0vx
	 f3gntFEk2jwMABTjwiM79vdVoyFAJx4W3ey2MtIQw4GxzX6C7qkf2HquFao2Uli449jap
	 HenTUwyKeJ77wOs+1jazQpnc0Lu3xdTAfrkRMNP+Ur7Xxi/9/Ct4BDmoV/4mJuvrnIuxD
	 d4iB5Mp33zjnu5LmFSMseORLSuzERABiSLenQ5fJgnnAJ6Bgv4Vp3t+rzMXmOHrY2fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meshstor.io;
	spf=pass smtp.mailfrom=meshstor.io;
	dkim=pass header.d=meshstor.io header.i=@meshstor.io header.a=rsa-sha256 header.s=google header.b=qtH74iBW;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA5D6606A325
	for <linux-raid@vger.kernel.org>; Sun, 20 Dec 2026 13:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA5D6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meshstor.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meshstor.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meshstor.io header.i=@meshstor.io header.a=rsa-sha256 header.s=google header.b=qtH74iBW
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso104200f8f.3
        for <linux-raid@vger.kernel.org>; Sun, 20 Dec 2026 05:13:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=meshstor.io; s=google; t=1797772404; x=1798377204; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m7Zc7mEPIngEe6Ap/sV0VKt2D5MixbvvJ4FJUAD26q4=;
        b=qtH74iBWdiVMHfzEUWCVeHsfOv2QO6OxfsakA8bIke9/q9oVEEm7UK3ZhDHtcdYX/Z
         Q6I6zIEEkJYbwPdEfy/MDU0qkbGfqR9NeuMb7cK1YbTCPa9+NBUVCs7iHgKSCEXNvoha
         CTwyQ85ibNmIabmbki4NwTfRzLKDLoeQkye/pL6mrQnAKhq6p09tuZ3z93LRUvEJ8ilc
         un1DZ2MW9WC/QMRaOFcWXqI7TCQgt5IzUT2YDz0z6c0m1Il46ETjlcRZdJrQlrpCeF6r
         /xN25lacRcqPbxeOh4GVH1Ke2KqgIgJRCU8XFzaQ+a3yHdsKpinVU8R+lvdhHmnJ6f7E
         Ee7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797772404; x=1798377204;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m7Zc7mEPIngEe6Ap/sV0VKt2D5MixbvvJ4FJUAD26q4=;
        b=WtNb4kc0qDQlhcNTPvusEljyLTrbZmdby9g6A4rBmAn0pEUN5WzWhUn6QwRWGeO/gE
         AaVd/dEobK7hfDcyW0dED2y9MUWCiHqf3ibk58LLHav5iL3620UwDQ2vRzgBj19nzPtO
         s4lI909fQvRSyljrx0y5z4bRob5Fplb8Yiuo+QLenD7BLFp0k3hqK1jhawr0pZR/D1Ig
         epa9Ay8Lwm8RdwOEBbAMHffqqt394NncsQvKIjpeC7KaSg8L9lV21On56xiN5NfgaOJx
         X516eBHdu9aE6egnVqZ9+SVBJGM4rulSlTXE2u6PE/iFbiHOT8zkir9sBlyFFiwNfSSZ
         IpYQ==
X-Forwarded-Encrypted: i=1; AL+hErH+EhS92VW6MKpsFx8JuV2YrR2lEMa8DhkTtPmQnUXfHmOVHq8zwPmD3hFqj8eiGklx9aDmPtLibJg9@vger.kernel.org
X-Gm-Message-State: AB4q+uGP5Zhp+2GM6VzhiBb9CSwwBzxI4tbsWPAON5FIUzGArA5erpu+
	02DER8rx476caHY0SkBACY/sRWtrWcj0pZCvuCqWxdAYoptQIm70V9l848TzQDl32g==
X-Gm-Gg: AZFdTZfFin9QG9PRvmzmnwscvXNaQ9Dcnn6SQdp8HWvD0bCIGbhPNuO4qfBAHGHhXpd
	8Hy8ISzAt8r7i2TqdQ61/kPCBfZe009DPZw7sf/sZr9Cx6/rQ5qJ74ilW2RHccv1tfn8mivhIhp
	5H4WFx0Rj/SyWccF+TkuDXp8jf4Fo8f5W3KrasZz7Wwrz5gBz/TG1OJXG2T9vrQ4eJZZVbZSShQ
	7LbI1WtnbSHZ/djQPVWsJeYCcWoDV6BEKgUfR+Zz/OVX6wG0Z8/o1VZiQCAzK38Lj3nFQW6x0ry
	ToFUU9y/AEdajKSuyzK7hLrh4uyX4ELNn56ygEhQt0rRYxddaZseJwotPh3WrIrXF5TNmA7hkpU
	pyuvKDvsMLD/4wDZ2Ie4pHs8ogIovPUWZ5y5NVL7D9bD3mpIYhKASEOusMU5ewpOsyZCokGLyvf
	4m4YNPlbufSnLx2Z5+cUez3FrU1bIQLfizpfJo04/Dbo3meGuD77a7g1Qp+GCf9MmpP1HyjzUWj
	hwHKxky6InxJgwYxF6wf3IyssXoX1rm9cv0KZ/aoH4kSrr8k/vQw+c8qM35CnkY7STHasjTeTDv
	4WhjFbrt2dfA5MZCWyII3FFNbRc8+BeNUxF3nsQ=
X-Received: by 2002:adf:e00c:0:20b0:4ba:a47a:f21d with SMTP id ffacd0b85a97d-4eee00d0f06mr5796079f8f.1.1797772404104;
        Sun, 20 Dec 2026 05:13:24 -0800 (PST)
Received: from ai-pc ([85.94.190.204])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm10475495f8f.31.2026.12.20.05.13.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:13:23 -0800 (PST)
From: Mykola Marzhan <mykola@meshstor.io>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	Corey Hickey <bugfood-c@fatooh.org>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] md/md-bitmap: keep dirty bits when starting a degraded array
Date: Sun, 20 Dec 2026 14:13:19 +0100
Message-ID: <20261220100000.612907-1-mykola@meshstor.io>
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

If a raid1 or raid10 array with a bitmap loses power during writes
and is then started with one device of each mirror, the devices
re-added later can be marked in sync although they differ.

While the array is complete, events_cleared catches up with events
within seconds of writing. After the power loss the array starts with
one copy of the data, so there is nothing to resync and resync_offset
is MaxSector. bitmap_load() then drops all dirty bits: on a degraded
array it keeps them only if events_cleared differs from events, and
otherwise drops those below resync_offset. The re-add skips the
regions that were being written.

raid1 has always set MaxSector in this case; raid10 only since
commit 7cc75c4252e8 ("md/raid10: avoid resync when there is no room
for redundancy").

The events_cleared check was added for a new or out-of-date bitmap,
whose bits are all set. It is right only for a new bitmap, whose bits
say nothing about a missing device. So use it only if the array is new
(events is 0), or if the bitmap is added to a running array
(MD_NOT_READY is not set).

The cost: with an out-of-date bitmap, the re-added devices are copied
in full, because such a bitmap cannot tell what they missed.

Fixes: 6a07997fc34a ("[PATCH] md: improve handling of bitmap initialisation.")
Fixes: 7cc75c4252e8 ("md/raid10: avoid resync when there is no room for redundancy")
Cc: stable@vger.kernel.org
Signed-off-by: Mykola Marzhan <mykola@meshstor.io>
---
Changes in v2:
 - Keep the events_cleared check for a new bitmap. v1 removed it, so a
   degraded array with a new bitmap kept all its bits set (Sashiko).
   Not fixed for 0.90 metadata: a new array starts with events 1 there.
 - Add Fixes: 6a07997fc34a (Sashiko) and Cc: stable.
v1: https://lore.kernel.org/linux-raid/20261213161404.488349-1-mykola@meshstor.io/

On raid10 some kept bits can remain NEEDED on the healthy array, as with
the current code after writes to a degraded raid10. The next start with
all devices clears them.

Tested in VMs with random power cuts on raid1 and raid10: re-added
devices differ in 67 of 240 runs before, 0 of 240 after. The mdadm test
suite gives the same results. Prepared with the help of an LLM; the
reproducer is available on request.

 drivers/md/md-bitmap.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/md/md-bitmap.c b/drivers/md/md-bitmap.c
index 4ba934de186c..12ae74641272 100644
--- a/drivers/md/md-bitmap.c
+++ b/drivers/md/md-bitmap.c
@@ -2237,10 +2237,15 @@ static int bitmap_load(struct mddev *mddev)
 	}
 	bitmap_close_sync(mddev);
 
-	if (mddev->degraded == 0
-	    || bitmap->events_cleared == mddev->events)
-		/* no need to keep dirty bits to optimise a
-		 * re-add of a missing device */
+	/*
+	 * Dirty bits tell where a missing device is out of date, keep them
+	 * for its re-add. Except if the bitmap is new: the array is new, or
+	 * the bitmap is being added to a running array (not MD_NOT_READY).
+	 * Then all bits are set and tell nothing.
+	 */
+	if (mddev->degraded == 0 ||
+	    (bitmap->events_cleared == mddev->events &&
+	     (!mddev->events || !test_bit(MD_NOT_READY, &mddev->flags))))
 		start = mddev->resync_offset;
 
 	mutex_lock(&mddev->bitmap_info.mutex);

base-commit: e6a5c9f5756f762a884d847f8a38ca8dd7ed7ab4
-- 
2.53.0

