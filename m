Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=106.153.228.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843199;
	b=SR+rU9TFmSi+jlmU9daI2HR6FjP4ZyWCNoM0s7MTPN/HIfbiv+dywXSSWb6cNYAPqfpE
	 IdCw+ddXebDHnUvO6p+HmOHXa129E0YQMeXY97IeJPQJFwNCtQArKjfB4FZ2plpWZznlw
	 kHs6Qkuq+pyxEhpu5DAMvImTLjMCf4CTka6n9VhbROmUFdRufFj12e4RwPn+mQgPbg9zv
	 UkHJ0FzLkBVGGOdW1DB2Qd2wPgFKNB+wyFl/U/43j22V3aon+BOBVAYapnOaMiBB08DgF
	 GQGoUMRRGgjQ31Tl5/mYsNmEJAMJy6+t7nEGHm+XHeId79lNZg8umaiQ8XXcByGfpYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843199;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 DKIM-Signature;
	bh=EqV3DpSxWGqFpqCv2euHGgOa6h3Gsjen1EQMoHMiV2w=;
	b=U5qEVNoX41p7jPC/TYuhuLvpGIhb19pq8+sQHk6OTl7Ss9CZVgX74Wx8gs++3lv/mydk
	 4bAorlsPRjWipOC7NU9yjWOz2y1TX6qu2lD6DLUdAqfZtA7zwx5OuEyEr/CsZxvOuXxrJ
	 9aqiCajYSC3aYtZ8wbevTLSnM8msUOsu9vkOydIdHo8Blj7rjWpUHW9MOgsbq/z57ijx+
	 5rOi/J0chEWzveeuOcwitOWz/AUkzb90/jHAwxFhtX0hO3XYtufirauHU15ZgRvi8EErI
	 fRW+Ft3yr7KEc8LETAv3zvqdM3ftzunid3OgIclZri0pEDttl+EtKUX7v+jQElYGxmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nifty.com;
	spf=pass smtp.mailfrom=nifty.com;
	dkim=pass header.d=nifty.com header.i=@nifty.com header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=s42u90x0;
	arc=none smtp.remote-ip=106.153.228.4
Received: from mta-sp-e04.mail.nifty.com (mta-sp-e04.mail.nifty.com [106.153.228.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C169606A31A
	for <linux-raid@vger.kernel.org>; Mon, 21 Dec 2026 08:53:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C169606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nifty.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nifty.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.com header.i=@nifty.com header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=s42u90x0
Received: from mta-snd-e09.mail.nifty.com by mta-sp-e04.mail.nifty.com
          with ESMTP
          id <20261221085310482.YGHT.67869.mta-snd-e09.mail.nifty.com@nifty.com>;
          Mon, 21 Dec 2026 17:53:10 +0900
Received: from sakura.ysato.name by mta-snd-e09.mail.nifty.com with ESMTP
          id <20261221085310387.ZKPP.60338.sakura.ysato.name@nifty.com>;
          Mon, 21 Dec 2026 17:53:10 +0900
Received: from SIOS1075.constellations.internal (ZM005235.ppp.dion.ne.jp [222.8.5.235])
	by sakura.ysato.name (Postfix) with ESMTPSA id C7D8F1C0321;
	Mon, 21 Dec 2026 17:53:09 +0900 (JST)
From: Yoshinori Sato <yoshinori.sato@nifty.com>
To: linux-raid@vger.kernel.org
Cc: yo-satoh@sios.com,
	Yoshinori Sato <yoshinori.sato@nifty.com>,
	song@kernel.org,
	yukuai@fygo.io,
	xiao@kernel.org
Subject: [RFC PATCH v2 0/4] md/bitmap: allow the bitmap to live on a separate block device
Date: Mon, 21 Dec 2026 17:53:00 +0900
Message-ID: <20261221085306.106606-1-yoshinori.sato@nifty.com>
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.com; s=default-1th84yt82rvi; t=1797843190;
 bh=EqV3DpSxWGqFpqCv2euHGgOa6h3Gsjen1EQMoHMiV2w=;
 h=From:To:Cc:Subject:Date;
 b=s42u90x09+wrPwJFczCeCN2Bt9ioTnkC6OolirK5RXEInoSwPC23Tgp2P6wJoXzu7iRSFrDF
 4ik98ocHsgWw08WpdvsltldYpqic5U1UNsrq3sl7Haznjl2O6hBGrw+lfaGOotmsZxOgp9aKyW
 fbSGTdv44x4Vf3lGKbvn2zft1lkHl/p9qYk9w4O9IbUz+BgfxoNM6TKTqiIDmDL4VRcumRZGZs
 INWOC4eE7fQ/p629QVXU6cvfdfYmY8lGxNBmFf69zsWJIa8ObvARIDBSCzWvPAzUQWZs8Pd3rU
 0TwkxVqxS+FOC+sipn9ou6B3iV8aXaIwcQPX9xXoYR1aFXpQ==

Background:

We run a large number of systems that use an external bitmap, so the
removal of the file-based external bitmap (CONFIG_MD_BITMAP_FILE is
already marked "deprecated") is a serious problem for us.
At the same time, it is not realistic for us to take on the work of
maintaining the file-based implementation ourselves.

So instead of a file, we propose storing the bitmap on a separate block
device.  This is easier to maintain than the file-based bitmap, and it
still meets our requirement of keeping the bitmap outside the member
devices.

Summary:

This series lets the md write-intent bitmap be stored on a dedicated block
device, as an alternative to the file-based bitmap, for setups where the
bitmap must live outside the member devices.

The device is attached with "dev:MAJ:MIN" written to md/bitmap/location
(running array), or with "MAJ:MIN" written to the new md/bitmap_dev
attribute (array not started yet).  The bitmap superblock is at sector 0
of the device, followed by the bits.  bitmap_info.offset stays 0, as for
file bitmaps.  The kernel never initialises the device; user space does.

Trust model: the same as the file bitmap.  The kernel checks the bitmap
superblock (magic, version, size), but for an array without persistent
metadata (e.g. mdadm --build) there is no UUID or event counter to compare
with, so pairing the bitmap device with the right array and members is the
responsibility of user space.

Changes since v1:

v1 received a review from Sashiko, which reported 19 issues:
  https://sashiko.dev/#/patchset/20261210082448.389528-1-yoshinori.sato@nifty.com?part=1
All of them are addressed in this version.

 - Do not release the bitmap device at the shared "out:" label of
   location_store(), which tore the bitmap down on success and on -EBUSY.
   Release it only on "none" and on the error labels of location_store(),
   and also when the array is stopped (md_clean()), when md_run() or
   do_md_run() fails, and in mddev_destroy() for an array that was never
   started.  Do not release it from bitmap_destroy().
 - Read and write the bitmap from the start of the device (sector 0);
   the layout is no longer "fixed at 4KiB".
 - Serialise location_show()/location_store() against the device pointer,
   and take the mddev lock in bitmap_dev_store().
 - Validate the MAJ:MIN string strictly (separator, digits, trailing
   newline, overflow), and reject: the array's own device, any md device,
   a read-only device, a device sharing a disk with a member (also checked
   when a member is added later), a device larger than a page in logical
   block size, and a device smaller than the bitmap (-ENOSPC, before any
   I/O).
 - Cap bitmap/space at the capacity of the bitmap device, and refuse
   bitmap_type changes while a bitmap device is attached.
 - Do not touch md_add_new_disk().
 - Add md_bitmap_has_backing() and use it where file/offset were tested,
   cover raid5 (PPL, journal), set_bitmap_file(), metadata_store(),
   llbitmap (unsupported) and md_bitmap_init_from_disk(); add stubs for
   CONFIG_MD_BITMAP=n (v1 failed to link in that configuration).
 - Return early from bitmap_write_all() when the bitmap is on a separate
   device, as for a file bitmap, instead of rewriting it every time a
   spare is added.
 - I/O: use on-stack bios for reads and bios from mddev->sync_set for
   writes, honour the "wait" argument, and write only the used part of the
   last page.
 - Fix the commit message (SET_BITMAP_FILE is not removed) and drop the
   unrelated changes to md_bitmap_get_id_from_sb(), export_rdev() and
   sync_super().

Testing (loop devices, RAID1, mdadm --build with a patched mdadm):
 - fail one member, write, stop, start degraded, --re-add: only the dirty
   region is resynced (a block corrupted on the stopped member outside of
   it stays untouched), and "check" gives mismatch_cnt 0;
 - zeroed bitmap device: start fails with "bad magic";
 - bitmap device smaller than one page, or too small for the bits: fails
   with -ENOSPC, no I/O beyond the end of the device;
 - bitmap device equal to a member, or on another partition of a member's
   disk: fails;
 - a failed --build releases the bitmap device, and it can be used again;
 - "none" detaches on a running array and "dev:" attaches it again;
   setting it twice fails;
 - bitmap_dev before start, repeated write, changing bitmap_type while it
   is set, malformed strings, and release when the array is removed
   without being started;
 - bitmap device already in use by another array: refused, the first array
   is not affected.
 v1 was also tested over nbd (Hyper-V); throughput and latency were
 comparable to the file bitmap.

Open points: llbitmap is not supported; user space support (mdadm) will be
sent after the kernel interface is settled.

Yoshinori Sato (4):
  md: add md_bitmap_has_backing() helper
  md/bitmap: allow the write-intent bitmap to live on a separate block
    device
  md/bitmap: keep dirty bits of a degraded non-persistent array
  Documentation: md: document the external bitmap device

 Documentation/admin-guide/md.rst |  26 ++-
 drivers/md/md-bitmap.c           | 270 +++++++++++++++++++++++++++----
 drivers/md/md-llbitmap.c         |   2 +-
 drivers/md/md.c                  |  95 ++++++++---
 drivers/md/md.h                  |  21 +++
 drivers/md/raid5-ppl.c           |   2 +-
 drivers/md/raid5.c               |   2 +-
 7 files changed, 361 insertions(+), 57 deletions(-)

-- 
2.47.3

