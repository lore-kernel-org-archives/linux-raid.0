Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797394107;
	b=UMWqg0AAK+fZY0R/tBp5dKokdFYHDvKlp2FjSpJPplcDDXinITKugRQc2GNuycSok8RC
	 7khnmjGuVY6952btV6gteKbCgoB9JJHMrxSi9Jj//vnVePg6TbB32DtVCJMZ/CAf0lReu
	 9hMNzBCzw0TL3+NqL1vBEFiuX2sOYo+IJANYo7oaCiyPQbzfSuYgL0ij4hFshuAoqJz1u
	 pt/lyz5HtSqxgVZzOkxsANbCvhqVUN620u6rez4Jj417rcfWXQf9VvqU1Di7vrWfZ0Kdc
	 bkky64JyZr5Ofn7/wJhqdJl2anjLYW7PHGl6vYn27x5HTjmPBqi50nw8DMeg14Gs83A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394107;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YZsQCXBfikhTBjTMmj+1tKf8TcydAhDVKC4NhKsnabI=;
	b=4Rj0Mc+8qmcgnJLl81eU/S3nuIRpa6ztFzO0iH5cSfKzTuUU8OUUgGz2/qQxKNetXQV+
	 I5+ixpznawZA4k/kW8ldsWGUPtqzMRdqFTmTY8brPQQ7mZKa9uQ9HkoTHm8TBY/RfwdSn
	 1x1/GG5FMPUFT1eRsDZD4NZnGIKn4VkZSbF5f0HiXEBZwK+oWCJ5LBES5LkgBL69NF8jM
	 mp9XVu2GuHsVFRBRLRF6mcPlr844WjWnX/K1le0vo1DVoDJcbEGcP4FBhzX4RJCLSnq/A
	 H/w4FhB7yu2bkYCE6m27twn7UiABiVhfJIhTGXnAdy9axNoPF9ByeX6MSXiZBgVWEQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ko+vfmqV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDA66606A33C;
	Wed, 16 Dec 2026 04:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ko+vfmqV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DAD11F00936;
	Wed, 16 Dec 2026 04:08:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797394106;
	bh=YZsQCXBfikhTBjTMmj+1tKf8TcydAhDVKC4NhKsnabI=;
	h=From:To:Cc:Subject:Date;
	b=Ko+vfmqVkbmcjGGltZ1f6M9LFUeCoHPao0HB/aur4MvQCBEz8n+jcB/SDxPzKuW4S
	 2ebDm42t7U9OCDTjLkMwoLvdvVax+dbSZMutEJdB083NG2b8k+GGJd6L/Yx7KwyJr/
	 ZtCg54xZ8ZiGY2N+kLPMatBHicluMnK0Cs3+02GFi+rEiQEjdMbZQmAdiuLSvDjSdz
	 762N8U6z2l7iynElEqmGqGd4pncyS984zk9CXFutpjJ/d5P85d04Ml+kB/cIVkzArJ
	 t+dTT5/HrZ2wv4SoFKpGVkoI47Io+NIhbUOIXOC2CUhbz8BouacCvGq6ILbFgguxkJ
	 F2VgkR2aZAoHA==
From: Yu Kuai <yukuai@kernel.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: Yu Kuai <yukuai@fygo.io>,
	linux-raid@vger.kernel.org,
	linux-block@vger.kernel.org,
	Aibing Chen <chenaibing@cmss.chinamobile.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Chandradhar Kumar <chandradhar.2003@gmail.com>,
	Chen Cheng <chencheng@fygo.io>,
	Chengyu Liu <lui2012qwq@gmail.com>,
	Chris Down <chris@chrisdown.name>,
	Corey Hickey <bugfood-c@fatooh.org>,
	Hristos Nenkov <nenkov2004@gmail.com>,
	Jack Wang <jinpu.wang@cloud.ionos.com>,
	Konstantin Nikiforov <helllamer@gmail.com>,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Li Youhong <liyouhong@kylinos.cn>,
	Miroslav Cimerman <mc@raidlab.org>,
	Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>,
	Ni Xiao <nixiao@fygo.io>,
	Qiliang Yuan <qiliang.yuan@linux.dev>,
	Sajal Gupta <sajal2005gupta@gmail.com>,
	Sanan Hasanov <sanan.hasanov@ucf.edu>,
	Tal Zussman <tz2294@columbia.edu>,
	Vasiliy Kovalev <kovalev@altlinux.org>,
	Yingjie Wang <x-professor@outlook.com>,
	Zheng Shuhao <viennaoffh@gmail.com>,
	Zhou Minqiang <zhouminqiang2@huawei.com>,
	incharilla <incharilla@incharilla.site>,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	zhanghao <zh_exit@163.com>
Subject: [GIT PULL] md-7.5-20261216
Date: Wed, 16 Dec 2026 12:08:09 +0800
Message-ID: <20261216040809.1024309-1-yukuai@kernel.org>
X-Mailer: git-send-email 2.51.0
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

Hi Jens,

Please consider pulling the following changes into your for-7.5/block
branch.

This pull request contains:

Bug Fixes:
- Fix RAID5 bad-block handling and incorrect reconstruction with two failed
  devices. (zhanghao, Miroslav Cimerman)
- Prevent RAID5 stripe-plug list corruption and write stalls during stripe
  drains. (Li Youhong, Miroslav Cimerman)
- Reject personality changes on failed arrays. (Sanan Hasanov)
- Complete unsupported RAID5 discards successfully to avoid failing stacked
  bcache devices. (Konstantin Nikiforov)
- Avoid spurious superblock-update warnings for auto-read-only arrays.
  (incharilla)
- Fix sysfs-control lifetime and interruption handling, and suspend arrays
  before slot removal. (Sajal Gupta, Jack Wang, Miroslav Cimerman)
- Restore bitmap missing-page accounting on resize rollback. (Chengyu Liu)
- Roll back device binding if block-device holder linking fails. (Nguyen
  Ngoc Thang)
- Preserve RAID10 geometry and recovery flags when reshape setup fails.
  (Chris Down, Hristos Nenkov)
- Correct PPL disk-add rollback and preserve active logs when removing
  replacements. (Yingjie Wang)
- Correct sync-work flushing and teardown, idle-sync completion, and
  recovery progress markers. (Li Youhong, Miroslav Cimerman)
- Skip persistent superblock validation for nonpersistent journal
  additions. (Zheng Shuhao)
- Validate RAID5 chunk sizes when resuming reshape to prevent division
  errors. (Vasiliy Kovalev)
- Size RAID5 worker arrays correctly for sparse NUMA node IDs. (Bart Van
  Assche)
- Fix RAID10 resync bio reuse, replacement-write status, and waits on the
  actual write devices. (Zhou Minqiang, Miroslav Cimerman)
- Reject inconsistent reshape metadata and unknown metadata versions during
  assembly. (Kyuwon Cho, Yingjie Wang)
- Flush RAID5 PPL member devices for flush requests to preserve fsync
  durability. (Miroslav Cimerman)
- Enforce v0.90 descriptor, disk and slot bounds during metadata handling
  and array configuration. (Chandradhar Kumar)
- Reject oversized RAID1 disk counts before allocating mirrors and resync
  pools. (Aibing Chen)

Improvements:
- Scale the RAID5 stripe hash with stripe-cache size to reduce lookup and
  locking overhead. (Miroslav Cimerman)
- Stop arrays with one RCU grace period instead of one per member. (Qiliang
  Yuan)
- Skip ineffectual RAID10 resync when no redundancy can be restored. (Corey
  Hickey)
- Identify the array and device in metadata write-error messages. (Chen
  Cheng)

Cleanups:
- Remove a redundant RAID1 sysfs unlink. (Shao Mingyin)
- Simplify superblock and bad-block page handling. (Tal Zussman)
- Update Ni Xiao's MAINTAINERS email address. (Ni Xiao)

Thanks,
Kuai

---

The following changes since commit 6e6d4b23e92742a9f56008beb35c20ed4902611b:

  loop: protect geometry changes in loop_set_status (2026-11-18 09:04:17 -0700)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mdraid/linux.git tags/md-7.5-20261216

for you to fetch changes up to e6a5c9f5756f762a884d847f8a38ca8dd7ed7ab4:

  md/raid1: reject oversized raid_disks values (2026-12-11 14:39:37 +0800)

----------------------------------------------------------------
Aibing Chen (1):
      md/raid1: reject oversized raid_disks values

Bart Van Assche (1):
      md/raid5: Fix out-of-bounds access on non-contiguous NUMA nodes

Chandradhar Kumar (3):
      md: validate v0.90 superblock disk bounds on load and sync
      md: maintain max_disks for v0.90 arrays in metadata_store and ioctl
      md: enforce max_disks and MD_SB_DISKS in raid_disks and slot sysfs stores

Chen Cheng (1):
      md: identify array and device in metadata write errors

Chengyu Liu (1):
      md/bitmap: fix missing_pages restore in resize rollback

Chris Down (1):
      md/raid10: Prevent data corruption after a rejected backwards reshape

Corey Hickey (1):
      md/raid10: avoid resync when there is no room for redundancy

Hristos Nenkov (1):
      md/raid10: Preserve recovery flags on reshape abort

Jack Wang (1):
      md: don't leak MD_CLOSING when array_state write is interrupted

Konstantin Nikiforov (1):
      md/raid5: complete unsupported discards successfully

Kyuwon Cho (1):
      md: reject inconsistent reshape state during assembly

Li Youhong (4):
      md/raid5: use dedicated llist for stripe plug
      md: fix stop_sync_thread() hang on new sync in idle path
      md: use work_busy() to flush sync_work in stop_sync_thread()
      md: fix sync_work vs array teardown races

Miroslav Cimerman (8):
      md/raid5: fix write stalls when a write is queued during a drain
      md/raid5: fix wrong read data on RAID-4/5 with two failed devices
      md/raid5: grow stripe hash table with the size of stripe cache
      md/raid10: don't fail a replacement on a successful resync write
      md: suspend the array before slot_store() removes a device
      md: don't update curr_resync_completed when curr_resync is ACTIVE
      md/raid10: wait for the devices of the write in wait_blocked_dev()
      md/raid5-ppl: flush the member disks for a flush request

Nguyen Ngoc Thang (1):
      md: don't ignore bd_link_disk_holder() failure in bind_rdev_to_array()

Ni Xiao (1):
      MAINTAINERS: Update Ni Xiao's email address

Qiliang Yuan (1):
      md: wait for a single grace period when stopping an array

Sajal Gupta (1):
      md: fix use-after-free in md_attr_store()

Sanan Hasanov (1):
      md: don't allow changing the personality of a failed array

Tal Zussman (2):
      md: remove ClearPageUptodate() from read_rdev()
      md: free the superblock and bad block pages with __free_page()

Vasiliy Kovalev (1):
      md/raid5: reject an invalid chunk size when continuing a reshape

Yingjie Wang (3):
      md/raid5: roll back failed PPL disk additions
      md/raid5: preserve active PPL log when removing a replacement
      md: check major_version before indexing super_types[] in analyze_sbs()

Zheng Shuhao (1):
      md: skip superblock validation for nonpersistent arrays

Zhou Minqiang (1):
      md/raid10: fix stale bi_offset in sync_request_write()

incharilla (1):
      md: dont warn about sb update on auto read only arrays

shao.mingyin@zte.com.cn (1):
      md/raid1: drop the redundant sysfs_unlink_rdev()

zhanghao (1):
      md/raid5: fix inverted condition in rdev_set_badblocks call

 MAINTAINERS            |   2 +-
 drivers/md/dm-raid.c   |   7 ++
 drivers/md/md-bitmap.c |   2 +-
 drivers/md/md.c        | 265 ++++++++++++++++++++++++++++++++++++++++---------
 drivers/md/raid1.c     |  19 +++-
 drivers/md/raid10.c    |  18 ++--
 drivers/md/raid5-log.h |   3 -
 drivers/md/raid5-ppl.c |  21 ++--
 drivers/md/raid5.c     | 169 ++++++++++++++++++++++++++-----
 drivers/md/raid5.h     |  19 +++-
 10 files changed, 429 insertions(+), 96 deletions(-)
