Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797105752;
	b=oPtB2GcbUUWiwJmL00oi7Ud1O5/Nn6L0+kJl1Qmto+QULgeJJhAF8qssQ9iLgCfqL40/
	 ScKT6kvcv/j5W6WuGlZzpCSr4Gk8qDwUpH0RH0mu1qS6mawJP/AhzevkKlgn9eV53GfNo
	 m8rNzt/bBBsoXwn/X6RVzA1lFWV5i5S1NaZrjfKF77lhJ7eS8lxVq8cgGOr2nK5MYlvXT
	 y1R8PcYt1ypTTf4iYytAbRFKrLNs8QcLs5xlpX72k/ES57JnNkMBKT9/FIYkES0qmueyl
	 LOsmmKyIdJfHoBbVgKnabhI40A7jyFlmpHWZD29CxEtlkGD5gRdOJlobjzNip6lzSLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797105752;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QN96N5iCsZAGVK1PsrbYdZC3+/uyIjAy0A2E54RTAPk=;
	b=MOX5VKOoytTatqO8QNCwaEktr3JYhID8O+HGAMzUlR8l1OiL+DjROJpR5lDU+gaPfViU
	 H1ISY5YVbPSruiu5sYmppirBq2UOh4Ed9LuGHmwT2w+OQEdZSXbsXjFpFoWg3VAeN1odb
	 HDZdC7xrqeEnZYHRorQeCj3OFkgbuUoLJiWRIpAHsRDmR/O2GZY2Z0T9uwh6ea/hDwtRB
	 WXgls9Dbs7C77csIsN2Gj7LSFG3JfnEAD4GC59aadjijZuYC2TS1o+PTpIGY7XrsOTuD2
	 gElj7bhAqaUYN8AgphipUkKyUXesczO6KKvsNe8cI22P1hc0X3INUYrho++a41v6ULw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YiC4+lZz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E37B606A331;
	Sat, 12 Dec 2026 20:02:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YiC4+lZz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A01251F0156C;
	Sat, 12 Dec 2026 20:02:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797105752;
	bh=QN96N5iCsZAGVK1PsrbYdZC3+/uyIjAy0A2E54RTAPk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YiC4+lZzX29Hv6TxLsl0joacMzQ7PbWvSvy7+IdU+VC5swCh37qU9x9eYXJ2ATuSs
	 f3aQwJnOVzSEk693l0eQCc1XePpNEPJHiG2lzcQH4jx9cM/FnvkfzCJ1vK9c6KgUYd
	 9i6FM52Cjtu4miikkjrKbPX/4NF2jht1zfvfuDLDZfJwwMBxpjuimYqWEQuleUjeUW
	 e7nwFFn3ds0YHVH2sxx1aHa/QyGiVTlMXnc7+wWT1BCyAm2oCAIBZjTayeqaQtYn4f
	 20IpsdBt8Ec6EHcGEijQADQfjz09XqbQTe3MoHorgkaawt3/HaNWqnZo1cAuyVLNqE
	 RassomBBRwTgg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	linux-raid@vger.kernel.org,
	Song Liu <song@kernel.org>,
	Yu Kuai <yukuai3@huawei.com>,
	Yang Luohan <ylh440104@gmail.com>
Subject: Re: [PATCH 6.12.y 1/2] md/raid0: use kvzalloc/kvfree for strip_zone and devlist allocations
Date: Sat, 12 Dec 2026 15:02:04 -0500
Message-ID: <2026-12-12-1-daily-reply-0020@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179708648637.2467.4150650843467668637@gmail.com>
References: <179708648637.2467.4150650843467668637@gmail.com>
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

> Backport of upstream commit 078d1d8e688d75419abfedcae47eab8e42b991bb.

Could you resend this as one threaded series, with a cover letter, that covers
6.18 as well as 6.12? 6.18 doesn't have 078d1d8e688d ("md/raid0: use
kvzalloc/kvfree for strip_zone and devlist allocations") or cf5963d6781d
("md/raid0: validate device count before allocating devlist") either and has
the same bug, and 6.12 can only take the fix once a newer tree has it. This 1/2
and the 2/2 also weren't threaded to each other.

For each patch, please:

  - put the upstream author in an in-body From: line (Gregory Price for
    the first, Chandradhar Kumar for the second); as mailed, both would
    be recorded as authored by you,
  - keep the upstream Signed-off-by chain as it is upstream,
  - use the standard reference, "commit <sha> upstream." or
    "[ Upstream commit <sha> ]", instead of "Backport of upstream
    commit <sha>.".

-- 
Thanks,
Sasha
