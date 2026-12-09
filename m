Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777425;
	b=Y/Fp93p09gqfYnsrIJf3nKWhtvRILRuupnVyT/cotOj0gxit8tvwKzT+gBf0oivI5w1O
	 ZAr5Ujb59NfEWfBf6dIb6DttntvXmiKzjC4e1oLOHNXHjTSRdldfygXDNuchfCCSGZeag
	 4bk7P4yChyOF9vi+IH0B88KmqOOGoygOwDjwWtYTsQy62OZd/guEHENfrJoWRjcsx632f
	 Iq36VrtFsO6OsMLkp/aoKNZ0+vSdxlK/EHsDYRkPRbIoCTnvTfDbnV0a7j+5p52frPuwu
	 Tcr4Z1tL4PdDdiw3jC4apljQ5Uq+Ork+Xdjn62/ypB/yEI0rUiaxEX3r0+FxRGwPEJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777425;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=84PDdJvBnB9BoOhSjS7vuW8jw82nIAa7aDX0NPQPVgs=;
	b=Ipx9rtoRkjL9wjxQBvq9AjN/kubWP37LXcNSGdel/C/w0rFBCSJYZTvXNjz7LF1F5pCf
	 QlJMywmW2buC2Vf4AgufyO73Wmm/MrhyFlLkpO0eBdi3wtV45Nxsko3YG/qNcAhyHI25i
	 VJOggdA4I79VuJnz4ml/BD/pKBg/8c4GMP7RIeziKAp6mzPh5QSiv0h4dOW/T+Jys9tPf
	 bc0Nl6G2vqNnzDdAuFjUfqeNceY3xcw7mZLuHdXeZhv5h2TSFc16n1texLmeD2YHV+NvH
	 WDNtg3Y08tyJLbnJrNyqvGOXjFn26V0HpLg85LtaKfGd3xEjGTfqfpUDUgIOvYRCmIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="RSEFzr/s";
	arc=none smtp.remote-ip=162.62.57.64
Received: from out162-62-57-64.mail.qq.com (out162-62-57-64.mail.qq.com [162.62.57.64])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4CB0606A31D
	for <linux-raid@vger.kernel.org>; Wed,  9 Dec 2026 00:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4CB0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=RSEFzr/s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796777392; bh=84PDdJvBnB9BoOhSjS7vuW8jw82nIAa7aDX0NPQPVgs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RSEFzr/s2Z+qZS5kcD4MS+WwH+oLFekJW7X0hdtCdTK3TLlHtW1EVUR32DU15njWF
	 JvPn6NFacSJzOpe3yxI0YwSWZFKGSSp4o2UaVCTyoFZxtSnxybCjFs9QY+iPai7ofx
	 kDCNqleTNTFCfhtnuDZihH47aTYfDmOyQ3Z71lPY=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id C7236456; Wed, 09 Dec 2026 08:49:50 +0800
X-QQ-mid: xmsmtpt1796777390tcems8m7b
Message-ID: <tencent_BDECC9A73581E10E88354FB4BBA748E7B00A@qq.com>
X-QQ-XMAILINFO: MeukCuWaRbQlrUKUZFRG1b93Uj0/YN4A8uRLgA3tzPdLwaL5uj5sMrFvPuLZoB
	 Hw3/Y7JoeSscB1gZCPGmMxwSfNXOC8aD9Tr6ILDgHo2wXm7xXT8XmePvIuib9MdaLX3rUrG4MCmc
	 5dl8BWagnCdusZaSyyPqUd6wHGJuUcDLpyn1GE930VLVtxF6FGKayFqRhQwLWZYlJTjBB+HxTRrn
	 1E7WFf4FEmRyJnPEvCTVNz3pEJUGO9eTUYaWtOTrmg17bQF4UTPN/ujUJZ0Qr1V8BnAW5jhyQQRY
	 crQzNx9NC6MC7X3FMx+0CjqJUfqwmipJLUdjy8q+todQ0CKpnHEDowY9t5r6Q+yN8IwmthK8Cavm
	 VF8M+ZxBzeZSMX4W5I/kv3KWms90g5N1XZyC1mAipVAA2XwEiJnCsQKScewQwseOS68LCZ3FIr+Y
	 ZfExnBR9axtrJYs0YAO56GRSTeO8nLt7Lppl6Wgg5UD/0/q1QIJrG0tr4nkkA/FUjI1Lzj7vfNGK
	 xeUzmb/ItUKZzobu9gnDwoyKpxmPov7acats7saE5DnLET0rAUb2WyFfWzZTty6WIaEXKEY6xYty
	 V4vuvMeLCteHA3DLWeFUB+lp9wci0u/kYzG3oDl9B7F4YhKj687DEs4iSjxzBE2pZThvRz4xpJfo
	 6ZONoIysjFJLBXh51DWZqzMdvd121PKF4jgZ1+w38fHm8P0TQ9egQa3ylLfbn7azfhVffosfNgQs
	 nS+pF9QIoQNlbNr4kUtK8XueMGHIbIOV8OzLnNVS9UYcghz+gK3zniI2v79yDT9XqS8fk7VMae8P
	 0FzNjfUaAegoxbpxnVX9iXHAFXlNSPa2BIdAUPOG/8upIUy0qU3SLc4IqjEhE5BfvqRmJNcJp3WG
	 Xr0NbIPYccvjIzqOeIENutuuZLQrpczfJQ4k0aQJCTOc+8QFVoKiGph+Im/kvqrEoi5cwPotfCOY
	 3udj0fZnoR2d0cFoPoV+k9xxUdm1/lUwO5axutHVTCcc46whMUWQH1c8Oyv5CAzi8m01QgpZTmQC
	 Hjy6V5O9+fxA057tFBOcbWPqUIkp1cBgjYUhMASn3CC7kb5lzw
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Shuai Liu <847807867@qq.com>
To: linux-raid@vger.kernel.org
Cc: song@kernel.org,
	yukuai@fygo.io,
	magiclinan@didiglobal.com,
	xiao@kernel.org,
	colyli@suse.de,
	syzbot+0b6aa84041fda6dffa9d@syzkaller.appspotmail.com
Subject: [PATCH] md/raid10: don't create an r10bio pool whose elements kmalloc can't serve
Date: Wed,  9 Dec 2026 08:49:49 +0800
X-OQ-MSGID: <20261209004950.2051232-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6b154105.7375a9b9.1d867b.1105.GAE@google.com>
References: <6b154105.7375a9b9.1d867b.1105.GAE@google.com>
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

SET_ARRAY_INFO accepts an unbounded raid_disks value and raid10_run()
sizes each r10bio mempool element with it: 72 bytes of header plus
32 bytes per device.  With raid_disks = 0x20003 the element size is
0x4000a8, above KMALLOC_MAX_SIZE (4 MB), so the eager element
allocation performed by mempool_create_kmalloc_pool() hits the
WARN_ON_ONCE_GFP(size > KMALLOC_MAX_SIZE) in ___kmalloc_large_node()
before the run fails with -ENOMEM as it otherwise would have.

Mempool elements can only come from kmalloc (there is no vmalloc
fallback), so make create_r10bio_pool() return NULL once the element
size exceeds KMALLOC_MAX_SIZE and let setup_conf() and
raid10_start_reshape() fail through their existing -ENOMEM paths.
Computing the size in size_t instead of int also keeps the helper
honest for raid_disks values whose real size no longer fits in an
int.

Verified on QEMU x86_64: with the reproducer the baseline kernel
prints the warning on every run, with this patch RUN_ARRAY fails
with -ENOMEM and no warning.

Reported-by: syzbot+0b6aa84041fda6dffa9d@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0b6aa84041fda6dffa9d
Fixes: c2968285925a ("md/raid10: extend r10bio devs to raid disks")
Signed-off-by: Shuai Liu <847807867@qq.com>
---
 drivers/md/raid10.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 066c431544974..7603fd03247c3 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -110,7 +110,10 @@ static inline int calc_r10bio_size(unsigned int raid_disks)
 
 static mempool_t *create_r10bio_pool(unsigned int raid_disks)
 {
-	int size = calc_r10bio_size(raid_disks);
+	size_t size = offsetof(struct r10bio, devs[raid_disks]);
+
+	if (size > KMALLOC_MAX_SIZE)
+		return NULL;
 
 	return mempool_create_kmalloc_pool(NR_RAID_BIOS, size);
 }
-- 
2.43.0

