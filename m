Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544693;
	b=0CxIVoLbXTqZDM2TgV5TrEzegRc1R8p8++wmkH73rr813FtDRRqtnSdhw43S4dv4BJwQ
	 PbRZLgp8AQ32DIO13cH7Z75hib5f0oWnfyzt2pzkIYm+Sw5mhOSw/44Ltbr7+8/kFdRz+
	 eNf7Hepi3KocrucmGz6w4wTfUcG6jktAt8hqT0nUs/Z6lk8A+qgIrEy3827XWy2+Hwku1
	 9dP+t39Y2uVo8DYHxHN0g6q7z4Qb1VIz1YspNv+xxz0/eX3uvHdJk9dqIbr+XYjeOiDcU
	 McorA/D8HSsCH+i/VoPqEfXrIgAeQEud8DLWN+QJ39ZCKMy3zRJWTQF9F1Yjr5TN8VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544693;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/QBjb629xlP/rTwv/GTXtbo8YQlPODMx605F0dRf2Bg=;
	b=l5VUBDseAD8guqjWWxqOwj5ljyEjTf+afr5VYoUpPEHn1VRsujwgiCuKZvuBQBoLS87j
	 NaD3qye6XL6K9DBh9GuK2aT0W/R9cY+vM+QKeIELeiPz7CilU+xpc1QXdSdXE1qfiQl2D
	 QfZDnNKN49M60X1jwbknZxgXm1Kfkv7KkgO0np7jnRsBo0Ud3rTaZ/4ZGcZGjkFiRg3jn
	 L8HW65EPwlc0selsF8fa367zO17YVpX2Gv7Xs8F9Ej2A42ruqahrquiq7aaZV31FGSyhn
	 1Q/tBZe0vDiGD2+xIXBS6ifqaeidn7Pdo3lL2FsCmyQjS2l7iIjEU/cSN/vGFaGD/Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=zuRlpqqK;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D97AE606A68F;
	Tue, 29 Dec 2026 11:44:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D97AE606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=zuRlpqqK
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id F1981C9336; Tue, 29 Dec 2026 20:44:51 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798544691;
	bh=vVQwnwnMikL+YPS4dMA9I0frxkA6OQr11K4VFe7wSk0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=zuRlpqqKGyL57dWW5EOO/RWK2/1w7udhMfeJbCE6iIw2TprNVxq7iuaR0hFtoXy83
	 eQkYN/GkEwc7NVb3NlL9hFBGez/n4Ph/TV0LfQ6qDw2QXYEP8ZhlA4lSELJO9vD4uE
	 RbJkJZg5nZH4/g3X59xYn/hyEgWPOMuu6sSO+fGo36Bxh5+ISSc7tWjAxynNwo4yss
	 k4a3ULg10FFf70ckzvblUiFDBTqOzVKiiUfFTjOTNJkbbaz4Zaj3Wq5OqFl4W3+Y/y
	 DE2EHESHa+wpXKrDh/gDIG1OEPJjyirsj7sjNhA82g5fs/si1JTWrSOIdnPO+d6Z3a
	 sYODRAv5mEwlg==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: stable@vger.kernel.org
Cc: Zhou Minqiang <zhouminqiang2@huawei.com>,
	Yu Kuai <yukuai@fygo.io>,
	Song Liu <song@kernel.org>,
	linux-raid@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH 6.18.y 6.12.y 6.6.y 6.1.y] md/raid10: fix stale bi_offset in
 sync_request_write()
Date: Tue, 29 Dec 2026 20:44:33 +0900
Message-ID: <20261229-raid10-stable-1@snowrabbit.org>
In-Reply-To: <20261229-raid10-stable-0@snowrabbit.org>
References: <20261229-raid10-stable-0@snowrabbit.org>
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

From: Zhou Minqiang <zhouminqiang2@huawei.com>

[ Upstream commit 45c21dacd2992c46797d2af5a8244f3d5692e778 ]

sync_request_write() reuses the bio that completed the resync read (fbio)
as the source bio of bio_copy_data(). Commit cc57858831e3 ("md/raid10:
fix data corruption and crash during resync") restored bi_iter.bi_size and
bi_iter.bi_idx, but missed bi_iter.bi_offset. When bi_offset is non-zero,
bio_copy_data() starts copying from the middle of the first bvec and
walks past the end of the bvec table:

    BUG: KASAN: wild-memory-access in bio_copy_data+0x3d4/0x8f0
    Read of size 1919 at addr 00050880ffff8881 by task md0_raid10/2674
    CPU: 7 UID: 0 PID: 2674 Comm: md0_raid10 Not tainted
    Call Trace:
      bio_copy_data
      raid10d
      md_thread

Commit d4aa57a1cac3 ("block: don't bother iter advancing a fully done bio")
added a fast path to bio_advance(): a bio that completes its full length
returns without calling __bio_advance(), which makes a stale bi_offset
possible and lets this bug be triggered.

The residue is produced when the block layer splits the resync bio inside
a merged bvec. The resync bio is built in raid10_sync_request() with a
series of bio_add_page() calls, and bio_add_page() merges physically
contiguous pages into one bvec. blk_mq_submit_bio() then passes the bio
to __bio_split_to_limits(), where bio_may_need_split() checks the merged
bvec against max_fast_segment_size (4096 bytes on loop), and exceeding
it forces bio_split_rw() to cut in the middle of the bvec and resubmit
the remainder. With all 16 resync pages merged into a single bvec:

split 1:  orig 65536 offset=0     -> frag 4096 | orig 61440 offset=4096
split 2:  orig 61440 offset=4096  -> frag 4096 | orig 57344 offset=8192
...
split 15: orig 8192  offset=57344 -> frag 4096 | orig 4096  offset=61440
no split: orig 4096  offset=61440

After these 15 splits, there is nothing left to cut, so the remaining
4096 bytes are submitted as the original bio itself. When it completes,
blk_update_request() calls bio_advance() with nbytes equal to bi_size,
which takes the fast path and skips __bio_advance():

    blk_mq_end_request
      blk_update_request
        bio_advance(bio, 4096)       /* 4096 == bi_size, fast path */
          bi_size = 0                /* bi_offset left at 61440 */

sync_request_write() then resets bi_idx to 0 but keeps bi_offset at
61440, so bio_copy_data() starts at offset 61440 of bvec 0 while claiming
to copy the full 64 KiB, and the crash above follows.

Reuse fbio with bio_reuse() so the iterator always starts at the beginning
of the first bvec, and no other field is left stale.

Fixes: cc57858831e3 ("md/raid10: fix data corruption and crash during resync")
Fixes: d4aa57a1cac3 ("block: don't bother iter advancing a fully done bio")
Signed-off-by: Zhou Minqiang <zhouminqiang2@huawei.com>
Link: https://patch.msgid.link/20261126080632.1598653-1-zhouminqiang2@huawei.com
Signed-off-by: Yu Kuai <yukuai@fygo.io>
[ There is no bio_reuse() here, so clear bi_bvec_done, which is the old
  name of bi_offset. ]
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 drivers/md/raid10.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 18b5695..51d8a3a 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -2334,6 +2334,7 @@ static void sync_request_write(struct mddev *mddev, struct r10bio *r10_bio)
 	fbio = r10_bio->devs[i].bio;
 	fbio->bi_iter.bi_size = r10_bio->sectors << 9;
 	fbio->bi_iter.bi_idx = 0;
+	fbio->bi_iter.bi_bvec_done = 0;
 	fpages = get_resync_pages(fbio)->pages;
 
 	vcnt = (r10_bio->sectors + (PAGE_SIZE >> 9) - 1) >> (PAGE_SHIFT - 9);
-- 
2.54.0 (Apple Git-157)

