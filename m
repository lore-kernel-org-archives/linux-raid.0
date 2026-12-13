Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178461;
	b=YlO9cDzHRtGC0JVS27bQQb8+ek8bF40+qWZmsVlfhf5XQLnJSGrHBOvpHjBiNrQ1U3bY
	 lN5INSIg7X8egYddwJ/QKyI1AIqG34NJv8d4gRVgYWQk3o5SVVW+LVWjoHSR5uqtWdcfo
	 5lEj8Tm6btBt9rk++/ZRpLbExF64yMXC7dk7yWT5dGUFj/y4QrN/VHOFUA8gQ/YS0HUyC
	 bQ+CfghbSjKmbWpkIS+IhENbQ8aW/QOim1OOSIuEFV6ufHgrGxD4A0dMbBjqhqwbMuRth
	 2ocFm+WiedbojUZ4blxifayQl6zQXD6xtv8vlYEjw9QHO28qtqGSc7HvNPZfsCu1LNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=juq8qC84nVbIlRPb3ZRJXx3h+ngoBd7DDgyFao2JmbI=;
	b=PBrZ5BaD+wCHLP+khwR4vU+pYBdZv63aF7YdzDVTQlKG8kCMwJ8XFj9ltHrWUdm+7y4F
	 gTfioo4tNlBnKeHvBcn/4UZy0UVkqv3tl/7P609KNDpZ3fRKFPDeeFo3iwmVQAdAgm2Ta
	 6d5f181IletYZjiOBctwM9KJEZte74A3c6NT6B0CJ/aIDFgI+/WGPYZ5NG7onGy5kiw2e
	 l6hEA55FErnbXkS0tJcW+YHd7Jtrqdek9ncFZOBlJGdLDhXpoel6THr5UsbYSIYTyt9dl
	 zjxp0Y9+eKyyVdnA23YswnWEgn74xJZIpPeK10D5YcuhS8TCEGl1BQnLKk9xL9jmZNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meshstor.io;
	spf=pass smtp.mailfrom=meshstor.io;
	dkim=pass header.d=meshstor.io header.i=@meshstor.io header.a=rsa-sha256 header.s=google header.b=kwaLMCes;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1816606A31D
	for <linux-raid@vger.kernel.org>; Sun, 13 Dec 2026 16:14:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1816606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meshstor.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meshstor.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meshstor.io header.i=@meshstor.io header.a=rsa-sha256 header.s=google header.b=kwaLMCes
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-490d59c3edaso1454081f8f.1
        for <linux-raid@vger.kernel.org>; Sun, 13 Dec 2026 08:14:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=meshstor.io; s=google; t=1797178459; x=1797783259; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=juq8qC84nVbIlRPb3ZRJXx3h+ngoBd7DDgyFao2JmbI=;
        b=kwaLMCesC42EQ6bpSMVUs0vdz61Z8e+wjquSYaM3vrpxvU08v3srfg7pQx9FELBzSv
         M6ol2j8EdNRSYMBDh2xEtFgZJoJWTHXEA+5Stcj5kthQXkulxnuNlVCPFvs4rKpUKUIP
         XTFFp5uG+lVUkM++SCZt7mOWENYLlvqtSB/1abX3H7gbqD5IpsNkTWdrYxOUMaSHPbBw
         wa1Z+466YOpXbrrBdAqYc5u4OM9flpKchn6j/b0E+29wlEjWkez61/J09kmTcmxtQvx8
         STDqzMyUKJiD76ekdXUNo/pvJooVsxvjYw4Rim9vRqbsjAIai/sU322k4pEgRF/Ef6vn
         JBxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797178459; x=1797783259;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=juq8qC84nVbIlRPb3ZRJXx3h+ngoBd7DDgyFao2JmbI=;
        b=uCGd18phRim/wn2W7C4q3Uj1PbQzs7zLDoiWa+JtJ8YGSSbNKOVTxVoytACOwJHIkb
         tnUmSScN5WO7tPlFKgRhYU5joOQCU/kmfvDCikQSXBlWsUKfGBT1bFYPB9e4zzu1rFei
         3KUK+cq/iQSahL7Xi8RwCeG64WUTl+4gaHRf3o4FJ1ROzBosPE032UKO5mTHQxQZIUZw
         kSyTqB38LP9K7di1RY7ds2ZzWu9F8s1MO5nKy0LseQKdh+ZrgpvlcncrBgqCfwdmGB39
         WCIpXbfOMX0koU7LPKlkLfgNj7iScHZ3PZ5SLxu5upX3LZZtIzhuA5Y4BGKlytvZCLjc
         dQcw==
X-Forwarded-Encrypted: i=1; AL+hErFyPAGkTHlOLpdaSeX37DoQRuWXLnyyaUfWt7k7kkQC4T4v4N4IkzrdCjCp/0Vwa5g3i/4bW4KHbSb4@vger.kernel.org
X-Gm-Message-State: AB4q+uHeC7voR8zmnIJAIUOXjko95FVdDH7DXdS9tj8IBHDyCREcKpO9
	1FoJGX3UvOXU0tZkii3424Tttdu31bqjKU/uktvUmVigBVa0P+P7qPHgTzoc/+DpmvVzKQLZB1C
	hZ99XPtUE
X-Gm-Gg: AZFdTZdCyO0PfARxJOFtnrhpRY5L2FEYHxbKYYUoQPPsLyTX0iCcmq5Qv8PQ6UR9/MZ
	hrOfNEGsh1RS0q2EJU6Qs4Vl0yjJRb7bRbvvp5yUXVetIkfmKud0tJpD3TYD5c9raxzYxenNA+L
	LyLFTNXa/VG9Pw5ffnSq/0ZbcDC6rwITXuRyX1QdwEf4Btu76ssDtNXeuZjNXwS+tQjls8Onzi6
	7dSSlEoMAyqwgCjMOqLYZAfSaxdad58Bjrajcv7zYUypb0tagsK8++BZ33Uzm0v/vEG9fp6+3QQ
	+qB612tgZDynvYC9rTb+CC9kI+NO40iIdmQ6og4vdyrHp3gPs7mJd6EPmU8FYpmfyFoJk+lqkGi
	SHYVUeZTABz13AqLoEdpdiijMNv8BPwruokG9nQnCRYmZtijC2iisZGdBfwnyORWgqsz3J8nzSl
	cDE/oaTb1En1qez8pEGCatn7mbpLx2C50Wwb1BFIURzkOx3AKHnvkZhBuvCsxHMU90I22l/D1f5
	1xYKXYWK6JZE57RAa7VHpv+5bZApi3+J0ZpECCagfc+2wyzlddLgrzsGt5QzQtbxTcH5QZFDdyT
	yYAN/qYSI52iX6qj842eQUp6lpinTdXA2aPwhjA=
X-Received: by 2002:adf:f9d0:0:b0:4e4:878f:b094 with SMTP id ffacd0b85a97d-4e4b805bd0amr7358798f8f.14.1797178459332;
        Sun, 13 Dec 2026 08:14:19 -0800 (PST)
Received: from ai-pc ([194.158.71.76])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9166sm4601408f8f.24.2026.12.13.08.14.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 08:14:18 -0800 (PST)
From: Mykola Marzhan <mykola@meshstor.io>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	Corey Hickey <bugfood-c@fatooh.org>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md/md-bitmap: keep dirty bits when starting a degraded array
Date: Sun, 13 Dec 2026 17:14:04 +0100
Message-ID: <20261213161404.488349-1-mykola@meshstor.io>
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

Remove the events_cleared check. It was added for a new or out-of-date
bitmap, whose bits are all set; these bits now stay set until the
array is complete. The missing devices need a full recovery anyway.
The cost: if the array crashes before then, the mirrors that still
have two copies are resynced in full.

Fixes: 7cc75c4252e8 ("md/raid10: avoid resync when there is no room for redundancy")
Signed-off-by: Mykola Marzhan <mykola@meshstor.io>
---
7cc75c4252e8 is only in md-7.5 so far. raid1 has had the same problem
since 2.6.14. md-llbitmap does not have it.

Tested in VMs on loop devices; a power cut switches all devices to
the dm error target at once:
 - power cut during writes, start with one device per mirror, re-add
   the others; raid1 and raid10 (near, far, offset): the devices
   differ in 55 of 175 runs before the patch, in 0 of 238 after
 - the same, with dm-delay holding back the last write to the
   devices re-added later: 20 of 20 runs before, 0 of 20 after
 - raid10 created with 2 of 4 devices: still no resync, as that
   commit intends
 - mdadm test suite: same results before and after

The reproducer script is available on request. The patch and the
tests were prepared with the help of an LLM.

 drivers/md/md-bitmap.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/md/md-bitmap.c b/drivers/md/md-bitmap.c
index 4ba934de186c..79c903cc2a94 100644
--- a/drivers/md/md-bitmap.c
+++ b/drivers/md/md-bitmap.c
@@ -2237,8 +2237,7 @@ static int bitmap_load(struct mddev *mddev)
 	}
 	bitmap_close_sync(mddev);
 
-	if (mddev->degraded == 0
-	    || bitmap->events_cleared == mddev->events)
+	if (mddev->degraded == 0)
 		/* no need to keep dirty bits to optimise a
 		 * re-add of a missing device */
 		start = mddev->resync_offset;

base-commit: c526b7cd32f75fea6021ffdab287b81cf38ddeb7
-- 
2.53.0

