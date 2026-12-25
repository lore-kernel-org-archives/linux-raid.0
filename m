Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194695;
	b=g3MyzSbAh6w5J3GmHfROXq+KteaTX4lI3IIDY+Lj6tCjdfTXZ90btGLsCDWpx9fKpnFf
	 erzmCT4AjX3ri5ziuMT0yZdRJ2R7PQPk3JGyfTYRzCxVAduS4oFNSOpCIVFzreSgn0g4h
	 26RXlY4SmCkSOXcE3MfND1NznsUyxsXNif+InfpggxeE2GvNI4jO0lEWMLUKaDgpD1vPg
	 X5zqUniVF8kcU0FZXMH/DUuKPHDPBdvsLt5l1dU8H8vX07kQYA9xPAGq+x6Z4Wvwevx0u
	 0WmDS+itqgEII7s6d5JhmZ2WSsPyku5Hj75C+JCRk1aZ5ls7xS/hF38OhARbX64ADPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194695;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=3O6wehlANIRIopoR4KcPp0XHTOA5zEpneny/a664JO0=;
	b=bJJ6Ybf8aFlFV7Dnyfd1nyCNCLMRLku6OltOEirSFpViT+FC1gYmW6p07Dy+D/ZHxZi0
	 JDDXMvjRHOTCz1X2STzR8MgF32jVBmavZjzLfKRm33GhzC4/3mbK5WJbEtuHsQ09MrxXU
	 KZttGIBzwQl+79dSa43c5WIzNNkkkZSAOCAesBhstbva4vhT+3PEGdSfl1YVaPdWb3v1R
	 N1IVoIX9GhURM1mdlgPpLUL02axmrlM0rREZbdcZSqv+dOG67zMZJu7eEucWwTVfUUtVi
	 leyHIt82vAocMzoUMluKXrwO6JWPP89od5tTa+KpLr6kJCmpBTp6xGBttbyEaQUC04Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="BOn/qJX2";
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B10606A31A;
	Fri, 25 Dec 2026 10:31:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68B10606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BOn/qJX2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=3O
	6wehlANIRIopoR4KcPp0XHTOA5zEpneny/a664JO0=; b=BOn/qJX2/xGIxmTIwe
	BpbWH5gl147S2IVxkBzlhrNf03Ui+JcsTjKIHnIVvab8ztUNMcChAdUMf6l3OW6a
	Dob3B/TazEgPUROPv5IBc/l+GlvAuoRjXVErnpo4EiPSxDoeDbYWbWRowUPjH4Uk
	nOTxQ0VI5jVHoQ4urPr9KxQqQ=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgD376PvRS5rZ4elNw--.61969S3;
	Fri, 25 Dec 2026 18:31:12 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v3 12/14] md: fix underflow for bad blocks that start before data_offset
Date: Fri, 25 Dec 2026 18:30:54 +0800
Message-Id: <20261225103056.825906-2-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261225103056.825906-1-dayou5941@163.com>
References: <20261225102000.793218-1-dayou5941@163.com>
 <20261225103056.825906-1-dayou5941@163.com>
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
X-CM-TRANSID:PygvCgD376PvRS5rZ4elNw--.61969S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7AryUWw4kXF4xAr1DZFWrXwb_yoW8WrWDpF
	WDtFy3try3AFW8Wws7ZrZxZFy5Z3sxW3y5J3yUGasrWa4rtws2gayUXr4UCa4DKF9xAF12
	qa1Fv3y5ua4DZFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j7o7NUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC+RDzomsuRfA6wAAA3y

From: Li Youhong <liyouhong@kylinos.cn>

badblocks_check() returns the start of the whole bad range, which is not
trimmed to the range that is checked. is_badblock() then subtracts
rdev->data_offset from it, and the result underflows if the bad range
starts before data_offset and ends after it.

This is possible after a reshape that increases the data offset, because
bad blocks are recorded with the absolute sector of the disk, and a range
that is recorded before the reshape can cross the new data offset.

The callers then consider that the bad range starts far behind the IO. For
example, raid10_write_request() stores 'first_bad - dev_sector' in an int
and gets a negative max_sectors.

Fix this problem by trimming the bad range to data_offset.

Fixes: 2230dfe4ccc3 ("md: beginnings of bad block management.")
Cc: stable@vger.kernel.org
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
 drivers/md/md.h | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/md/md.h b/drivers/md/md.h
index a42d1ae60031..50b932b568ed 100644
--- a/drivers/md/md.h
+++ b/drivers/md/md.h
@@ -303,8 +303,14 @@ static inline int is_badblock(struct md_rdev *rdev, sector_t s, sector_t sectors
 		int rv = badblocks_check(&rdev->badblocks, rdev->data_offset + s,
 					sectors,
 					first_bad, bad_sectors);
-		if (rv)
+		if (rv) {
+			/* The bad range can start before data_offset */
+			if (*first_bad < rdev->data_offset) {
+				*bad_sectors -= rdev->data_offset - *first_bad;
+				*first_bad = rdev->data_offset;
+			}
 			*first_bad -= rdev->data_offset;
+		}
 		return rv;
 	}
 	return 0;

