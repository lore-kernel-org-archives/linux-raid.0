Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892851;
	b=hLq9USAobI+TUySAxx715aUChJKEzlMhJQTybMjU27LZCBzJ6KtJybD2zSKgyIjaDJuc
	 vYRkXaXXSO9sfFXMH5O5znPbTuBIKkH3v9jzJ54ApqxZ/moLYeLFY1FdCXPpaMF9YxADH
	 7OqhapHqwcNxDYHRFTcwWXYtm3qGrG5SxRzRzmxFC/cWolC91Pj18iDeYQ+VS6QCjp5Vt
	 z+ZTECh7cKSad1/dafMwhYRoQ3aL/nTnmybkFZ53MgmgGGGtPgC7DgyKrVWjXOPXucIxU
	 vr1B/ZJZB1t92YCrY3G+EAeU1RPJ5YHHhqic4FlKi/X2P3ZIswKL6rt8bAwDOffp3nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892851;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PFrDt1ciOuBq0/02emz1PqMgAkGtT6O8i9SwzadJH+c=;
	b=YKm6R6e69tK/m8LsYj6ypHkX2rBXNkH2DFu9J7zLPquSsskJ8RhblkTnb2u6VYxQmXba
	 uVghrQ9IQgCqhlc9tgEWtM/5nahUKODnrUOAYFbJiVF8anLCecsNIT2IBX8I3pfOz98p4
	 sbu9eAhK5w1EHcjgzsHFKz8e5EKjKXDpzALgWXYLH/pt8HKbHSvW2otsyOu6pUrHJwyBW
	 pyObFIPSKwzfwVCwoTlPZPlGXO79YIjF4dQT74lW7L4fIUVw1hasKRhAqopTGFvyZI3Qe
	 I3SsmfgynpiTbtXhNdcZqdZ8RX9BdVO3L7CvjjPzA/gCcenYVHhWmlO6CjglPHr7MkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCNTl3WP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0471606A68F;
	Thu, 10 Dec 2026 08:54:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCNTl3WP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 280831F00A13;
	Thu, 10 Dec 2026 08:54:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892850;
	bh=PFrDt1ciOuBq0/02emz1PqMgAkGtT6O8i9SwzadJH+c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gCNTl3WP7c+g3YuxpaabJI1lHgELIv0yGEcIbnDC8gu24lSn8esdVuwUjBkpRXr/I
	 P3mQ7PsqWG9g9RfI0SpsYuFn7LgqkkYnSLFy4JsYlWWpV9FtbwH/C0ywn1SMsXbFSz
	 m6fX74OdwPvdGtyAGZKJLETqmOAFCoLhMUJeBXexKNj1J4d2zaBFsuorg0+KHxhh50
	 62hAP8rIUwWezjfGPiiJf5ZxPLMMM0vjD7CUKDuobNmLY9wTf07x/1mqwLnQzYYWWu
	 r2Ff8/FSGpkiGoM8G1u1S49NBTz9x05RTfUR2PAMEK1IKLiVRFDqF9/G9+MscSIlxE
	 AVzudvT6w6pGQ==
From: Yu Kuai <yukuai@kernel.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>
Cc: linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md/md-llbitmap: skip load state walk for single-disk RAID1
Date: Thu, 10 Dec 2026 16:53:36 +0800
Message-ID: <20261210085356.413116-6-yukuai@kernel.org>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261210085356.413116-1-yukuai@kernel.org>
References: <20261210085356.413116-1-yukuai@kernel.org>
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

From: Yu Kuai <yukuai@fygo.io>

llbitmap_load() walks all chunks with BitmapActionReload, or with
BitmapActionStale when the bitmap was marked stale. For a RAID1 array
configured with one disk, there is no redundant member to recover from,
so changing chunk states to schedule recovery during load is unnecessary.

Skip the load-time state-machine walk for single-disk RAID1. Keep
bitmap initialization and the existing load behavior for multi-disk RAID1
and all other levels unchanged.

Signed-off-by: Yu Kuai <yukuai@fygo.io>
---
 drivers/md/md-llbitmap.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/md/md-llbitmap.c b/drivers/md/md-llbitmap.c
index 81e05ab92fd2..210db965af33 100644
--- a/drivers/md/md-llbitmap.c
+++ b/drivers/md/md-llbitmap.c
@@ -1498,11 +1498,12 @@ static int llbitmap_load(struct mddev *mddev)
 	ret = llbitmap_expand_pages(llbitmap, llbitmap->chunks);
 	if (ret) {
 		mutex_unlock(&mddev->bitmap_info.mutex);
 		return ret;
 	}
-	llbitmap_state_machine(llbitmap, 0, llbitmap->chunks - 1, action);
+	if (mddev->level != ID_RAID1 || mddev->raid_disks != 1)
+		llbitmap_state_machine(llbitmap, 0, llbitmap->chunks - 1, action);
 	mutex_unlock(&mddev->bitmap_info.mutex);
 	return 0;
 }
 
 static void llbitmap_destroy(struct mddev *mddev)
-- 
2.51.0
