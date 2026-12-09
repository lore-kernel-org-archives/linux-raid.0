Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783673;
	b=bxVWpGd2I4herc3njkSAvMc394z+W4VJe0QpZurshayILnWhoHCqTw28JglkE0B6OBc8
	 uF6atAeqei3bBgLfYsBuolMdnp7ctIqMSpaY9Z1xT50WMiThkMQnX369FB2tG2yJKmoH9
	 fLauAoUmpUBOCv65/HmECiIKpmaHuJ75U4tchmYxxP2f0dMiKTCH5u+q9jAAm83drinWy
	 JhcJT3eF1w1mv8vJdyc3C/xMXakRFCiXg4Ysl+2odHLGhHYRCRUXr9z4/y8jcej3DmSEz
	 fDPu9dBYaT/rHmOyIaJoJbfWisecWWWCGvwfQabBYiUptRn/osz4TsXGK05UAd6LEoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XK8j4u3b53n180lRHczWrljgynjsYUS9Qddi/3Ya/m8=;
	b=4U6Heseo7D+oFVey6/3sZXyeSlkuVS99sgjM29iL5mhfvG2A5iJzrtASc6dxyqf8ytrl
	 MA+TE5Q32V8TZRIMkpCIl3+AuchC7+UiuYmSiZcXqBxqqCr+FGIDbUyRrnEHVabg1PFfP
	 jw9Owt0S9vDnxGcM1OZtQGweUJhZJcoDmueYy9C2FYjnhMzlBPAYj7eCXZTeNYVnxQ6nm
	 SsJbTNJjNk9VdvKNDZW9IIfrzkVyKeHL+MwJqwB3aEp1wkxrdYgS5EJEVKa93U+IOErxH
	 3N9QAg7rIx/FWiNP6JOkA8ZowJC3GQqPULLmyg4axIPV+YWlfew4EN9m6szyF16RRjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YsVmE4gG;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D39C606A31D
	for <linux-raid@vger.kernel.org>; Wed,  9 Dec 2026 02:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D39C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YsVmE4gG
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so364155f8f.1
        for <linux-raid@vger.kernel.org>; Tue, 08 Dec 2026 18:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796783672; x=1797388472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XK8j4u3b53n180lRHczWrljgynjsYUS9Qddi/3Ya/m8=;
        b=YsVmE4gGBrbj0+xpTWcGwTp0lDCM+Ht7UsXNhu4w1BQyjZIZ8eKwCgNxY1jSK4AW7+
         UQ+u/gEqZzB09Ay5zCUSreiZl7yvpsVzZi7kS+dBJFNPOQjkBuKqmLnLQWLmi6NU/sh+
         hcB7k779u9bzmTDcqnyjkAn92hW66qaFFO7JejZwI/miQEtH57VrcP0760U6YaNPVoCT
         cIIxjQBvfAwZ48kFVSFkuW/3BaOB9BguemRdYUTZSB+zNaajhH5sIFxCcJLBZUlXCLj/
         rNZVZ0Ytbsy0u444u+gOEQPDRln+syY42HWV7vv5EAnRMB2ZE7P3AcjHtsrOQ0+Utm7s
         KEQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796783672; x=1797388472;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XK8j4u3b53n180lRHczWrljgynjsYUS9Qddi/3Ya/m8=;
        b=RG6StHvhyy2OmuvSt8+N1+Jj1LmdhRwwnGsZgicLb3ZXCR81tVCmXTr2vdZqZQkf7/
         PsYgX9ExH1LMYX1dxz42RZzL9+p/SIFKXWMuKU1AuqWSfS+SZwTWpdr1Ty9ZK3JHiMXB
         70kILu5pAnaf20MX307WKoVrKt6gE8DUyzAtNk89sLmr4Nb+P2bWcukmfcaFPRqxVqjE
         32GLCbXMoT56GUg4yGsLNBOJoQHK4FRLutCgUrdw2XpAbywmy2MlCmBkn4gtG588Dx2t
         iTprGKz6ggbO2OLoa2WtPV0EyzX7KDY3xK/WtPMLTLxtmr7dU2P5s7PCkYjI1QjuweOZ
         ULYg==
X-Gm-Message-State: AB4q+uFgX5jaCICILtBwQKB5PtJkShA6GILpinGu7iVDOs3jUHazTyoB
	I5vEA2Z74jaxHg0xmSa4ITDjQ2nWVWdmexMyl9Z9OjLSZyCzaRdMfTFBhw0hw1mwTJ4=
X-Gm-Gg: AZFdTZdotBun0B1MYhwHr5h60v47as7JLf/7YQSKTU1ygOSJKaCaCo+CHuIACQ9p6vk
	HEnaIDkChfMIGUnZl5Yl9a2xfE5MkoXZru1bCuGwuHcPsqYVuGTvG+Gej9bvVbV2lA7x1hRSa2E
	8DLAFYWZYZGlsi30kLrIAI13W6ZUThs2RbPCL3NKZQuUNfJGKfzGYZNqYe8bIVzoOdaj6STRZdB
	MAe029MACj88CetrDn6iiWxyLB9zh1FHQlNySsP2lG/BQc7YYUomkZwDxi0p8ahkk8FZ6CLpMGo
	7DvEUrOL1bvh2e00vhkzGaN1fTVEjcvYxDVe1vqaO+XgjOlJ364Dqf+NvO05diWSJNNqzX+AWBG
	mLzHc3B8gMLZr69gwRJpyRslNzfBWgzD3bzAbrcEIM0xI/hxOPFlx+e2QMfoyb+psJp3bKr9LXr
	iCq9F1gtGN5XkZPOFCndItJuP24BzlY2+oyYBR491O7obRfwvhWAxUTn6nIzOMM7Td3s7arGDbz
	kSXNrGWjvtsbovRzpv9ykrCmBJlFRKyRxbaYuWq3JUIBUVXAa1EvDL823/FXfNDlE42vKGo9gr1
	L1WWojWPy+2g3RIUCtnAInkn8W0gH/lC0XRaPxviz9mffFpk0IUmYQA9Uc07aa8uusNyeQZEqQ=
	=
X-Received: by 2002:a05:6000:288b:b0:4a8:eed3:760 with SMTP id ffacd0b85a97d-4e04888e953mr2232169f8f.31.1796783671458;
        Tue, 08 Dec 2026 18:34:31 -0800 (PST)
Received: from DESKTOP-OL07BOP.localdomain ([87.116.178.237])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5dc3sm2539403f8f.14.2026.12.08.18.34.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:34:31 -0800 (PST)
From: Hristos Nenkov <nenkov2004@gmail.com>
To: linux-raid@vger.kernel.org
Cc: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Xiao Ni <xiao@kernel.org>
Subject: [PATCH] lib/raid: check RAID6 RMW parity against a scalar reference
Date: Wed,  9 Dec 2026 03:32:08 +0100
Message-ID: <20261209023208.454450-1-nenkov2004@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The RAID6 KUnit suite exercises read-modify-write with randomly chosen
ranges. The P+Q recovery check regenerates parity through the selected
backend. Add a deterministic check with a separate scalar reference so
the expected result does not depend on that backend's parity generator.

Test updates to the first disk, a middle range, the last disk and the
full data stripe. Recompute P with XOR and Q with the RAID6 field
polynomial, then check both buffers byte for byte. Preserve the existing
randomized recovery and RMW coverage.

The RAID6 KUnit suite passed on x86_64 using QEMU TCG with -cpu qemu64,
GCC 13.3.0 and recovery backend intx1. The sse2x1, sse2x2, sse2x4 and
int64x1 cases passed. The optional benchmark was skipped by configuration.

The separate userspace harness completed 72 parity comparisons across
nine SSE2, AVX2 and AVX-512 assembly variants from the base commit. It
reported mismatches when either P or Q was deliberately left stale.

Assisted-by: Codex:GPT-6
Signed-off-by: Hristos Nenkov <nenkov2004@gmail.com>
---
 lib/raid/raid6/tests/raid6_kunit.c | 64 ++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)

diff --git a/lib/raid/raid6/tests/raid6_kunit.c b/lib/raid/raid6/tests/raid6_kunit.c
index 7d0a1ec98..a7f5d1fe1 100644
--- a/lib/raid/raid6/tests/raid6_kunit.c
+++ b/lib/raid/raid6/tests/raid6_kunit.c
@@ -222,12 +222,76 @@ static void raid6_test_one(struct kunit *test)
 		test_rmw(test, nr_buffers, len);
 }
 
+static void test_rmw_parity(struct kunit *test)
+{
+	enum { nr_data = 4, nr_disks = nr_data + 2, len = 512 };
+	const struct test_args *ta = test->param_value;
+	static const struct {
+		int first;
+		int last;
+	} ranges[] = {
+		{ 0, 0 }, { 1, 2 }, { 3, 3 }, { 0, 3 },
+	};
+	u8 *p = test_recov_buffers[0];
+	u8 *q = test_recov_buffers[1];
+	void *ptrs[nr_disks];
+	unsigned int i;
+	int d, off;
+
+	if (!ta->gen->xor_syndrome)
+		return;
+
+	memcpy(ptrs, test_buffers, sizeof(ptrs));
+	for (i = 0; i < ARRAY_SIZE(ranges); i++) {
+		int first = ranges[i].first;
+		int last = ranges[i].last;
+
+		for (d = 0; d < nr_data; d++) {
+			u8 *data = ptrs[d];
+
+			for (off = 0; off < len; off++)
+				data[off] = (off + d * 19) ^ (off >> 4);
+		}
+
+		ta->gen->gen_syndrome(ARRAY_SIZE(ptrs), len, ptrs);
+		ta->gen->xor_syndrome(ARRAY_SIZE(ptrs), first, last, len, ptrs);
+		for (d = first; d <= last; d++) {
+			u8 *data = ptrs[d];
+
+			for (off = 0; off < len; off++)
+				data[off] ^= 0xa7 + d * 17 + (off >> 3);
+		}
+		ta->gen->xor_syndrome(ARRAY_SIZE(ptrs), first, last, len, ptrs);
+
+		/* Recompute P and Q over GF(2^8), modulo x^8 + x^4 + x^3 + x^2 + 1. */
+		for (off = 0; off < len; off++) {
+			u8 px = 0, qx = 0;
+
+			for (d = nr_data - 1; d >= 0; d--) {
+				const u8 *data = ptrs[d];
+				u8 reduction = (qx & 0x80) ? 0x1d : 0;
+
+				px ^= data[off];
+				qx = (qx << 1) ^ reduction ^ data[off];
+			}
+			p[off] = px;
+			q[off] = qx;
+		}
+
+		KUNIT_EXPECT_MEMEQ_MSG(test, p, ptrs[nr_data], len,
+				       "RMW range %d..%d: P mismatch", first, last);
+		KUNIT_EXPECT_MEMEQ_MSG(test, q, ptrs[nr_data + 1], len,
+				       "RMW range %d..%d: Q mismatch", first, last);
+	}
+}
+
 static void raid6_test(struct kunit *test)
 {
 	int i;
 
 	for (i = 0; i < RAID6_KUNIT_NUM_TEST_ITERS; i++)
 		raid6_test_one(test);
+	test_rmw_parity(test);
 }
 
 static void raid6_benchmark(struct kunit *test)

base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
